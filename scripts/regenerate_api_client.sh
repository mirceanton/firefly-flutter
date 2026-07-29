#!/usr/bin/env bash
# Regenerates packages/firefly_api_client from the Firefly III OpenAPI spec.
#
# Usage:
#   scripts/regenerate_api_client.sh [spec-version]
#
# spec-version defaults to the value already in openapi/firefly-iii-v1.yaml's
# filename convention (see firefly-iii/api-docs repo `dist/` folder for available
# versions, e.g. v6.6.6). Pass one to fetch a newer spec before generating, e.g.:
#   scripts/regenerate_api_client.sh v6.7.0
#
# Requires: node/npx (runs openapi-generator-cli via npx), Java (for the
# generator jar), and the Dart SDK (to run build_runner inside the generated
# package).
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SPEC_PATH="$ROOT_DIR/openapi/firefly-iii-v1.yaml"
OUT_DIR="$ROOT_DIR/packages/firefly_api_client"

if [[ "${1:-}" != "" ]]; then
  SPEC_VERSION="$1"
  echo "Fetching Firefly III OpenAPI spec ${SPEC_VERSION}..."
  curl -sL --fail \
    "https://raw.githubusercontent.com/firefly-iii/api-docs/main/dist/firefly-iii-${SPEC_VERSION}-v1.yaml" \
    -o "$SPEC_PATH"
fi

echo "Patching known spec gaps..."
# Firefly's published spec omits "Category" from AttachableType, but the live
# server accepts and round-trips attachments with attachable_type=Category
# (verified empirically against a real instance — the web UI relies on this).
# Idempotent: only inserts if not already present, so re-running is safe.
python3 - "$SPEC_PATH" <<'EOF'
import sys
path = sys.argv[1]
with open(path) as f:
    text = f.read()
marker = "    AttachableType:"
start = text.index(marker)
block_end = text.index("\n    ", start + len(marker))
block = text[start:block_end]
if "Category" not in block:
    block = block.replace("        - Tag", "        - Tag\n        - Category")
    text = text[:start] + block + text[block_end:]
    with open(path, "w") as f:
        f.write(text)
EOF

echo "Generating Dart Dio client from $SPEC_PATH..."
npx --yes @openapitools/openapi-generator-cli generate \
  -i "$SPEC_PATH" \
  -g dart-dio \
  -o "$OUT_DIR" \
  --additional-properties="pubName=firefly_api_client,pubVersion=1.0.0,pubDescription=Generated_Firefly_III_API_client,pubAuthor=Mircea,dateLibrary=core,serializationLibrary=built_value"

# openapi-generator scaffolds a test/ and doc/ tree we don't use for a vendored client.
rm -rf "$OUT_DIR/test" "$OUT_DIR/doc" "$OUT_DIR/git_push.sh" "$OUT_DIR/.travis.yml"

echo "Silencing generated-code lints..."
cat >> "$OUT_DIR/analysis_options.yaml" <<'EOF'
    unused_import: ignore
    unused_element_parameter: ignore
EOF

echo "Patching known generator bugs..."
# AccountSearchFieldFilter has an enum value literally named "name", which
# the generator emits as `static const AccountSearchFieldFilter name = ...`,
# colliding with built_value's inherited `EnumClass.name` instance getter and
# failing to compile. Rename just the Dart-side identifier; the wire value
# ('name', used for (de)serialization) is untouched.
FILTER_FILE="$OUT_DIR/lib/src/model/account_search_field_filter.dart"
if [[ -f "$FILTER_FILE" ]]; then
  sed -i.bak \
    "s/static const AccountSearchFieldFilter name = _\$name;/static const AccountSearchFieldFilter byName = _\$name;/" \
    "$FILTER_FILE"
  rm -f "$FILTER_FILE.bak"
fi

echo "Running build_runner to generate built_value serializers..."
(cd "$OUT_DIR" && dart pub get && dart run build_runner build --delete-conflicting-outputs)

echo "Done. Review the diff under packages/firefly_api_client before committing."
