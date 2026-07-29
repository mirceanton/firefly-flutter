#!/usr/bin/env python3
"""Regenerates lib/core/utils/mdi_icons.dart and assets/fonts/materialdesignicons-webfont.ttf
from a pub-cache checkout of material_design_icons_flutter.

We don't depend on that package directly: its generated `_MdiIconData extends
IconData` class stopped compiling once Flutter marked `IconData` a `final
class` (see icon_data.dart in the Flutter SDK), and the package hasn't been
updated since 2023. Its font asset and codepoint table are still good, so we
vendor just those two things as plain data instead of the broken Dart code.

Usage:
    dart pub cache add material_design_icons_flutter   # or add+remove it once
    scripts/regenerate_mdi_icons.py [version]           # default: latest cached

Then review the diff under lib/core/utils/mdi_icons.dart and
assets/fonts/materialdesignicons-webfont.ttf before committing.
"""

import glob
import os
import re
import shutil
import sys

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PUB_CACHE = os.path.expanduser(
    os.environ.get("PUB_CACHE", "~/.pub-cache/hosted/pub.dev")
)


def find_package_dir(version: str | None) -> str:
    pattern = os.path.join(
        PUB_CACHE, f"material_design_icons_flutter-{version or '*'}"
    )
    matches = sorted(glob.glob(pattern))
    if not matches:
        sys.exit(
            f"No cached material_design_icons_flutter found at {pattern}.\n"
            "Run `dart pub cache add material_design_icons_flutter` first."
        )
    return matches[-1]


def main() -> None:
    version = sys.argv[1] if len(sys.argv) > 1 else None
    pkg_dir = find_package_dir(version)
    print(f"Using {pkg_dir}")

    font_src = os.path.join(pkg_dir, "lib/fonts/materialdesignicons-webfont.ttf")
    font_dst = os.path.join(ROOT_DIR, "assets/fonts/materialdesignicons-webfont.ttf")
    os.makedirs(os.path.dirname(font_dst), exist_ok=True)
    shutil.copyfile(font_src, font_dst)
    print(f"Copied font to {font_dst}")

    icon_map_src = os.path.join(pkg_dir, "lib/icon_map.dart")
    with open(icon_map_src) as f:
        text = f.read()

    pattern = re.compile(r"'([a-zA-Z0-9_]+)':\s*_MdiIconData\((0x[0-9a-fA-F]+)\),")
    matches = pattern.findall(text)
    if not matches:
        sys.exit(f"No codepoints matched in {icon_map_src} — format may have changed.")
    print(f"Extracted {len(matches)} icon codepoints")

    lines = [
        "// Generated from material_design_icons_flutter's icon_map.dart codepoint",
        "// data (MIT-licensed package, Material Design Icons glyphs). Vendored as a",
        "// plain const map — not the package itself — because that package's",
        "// generated `_MdiIconData extends IconData` no longer compiles once Flutter",
        "// marked IconData a `final class` (breaking third-party subclassing).",
        "//",
        "// Every value is a literal `const IconData(...)` inside a `const` map, so",
        "// Flutter's icon tree shaker can still statically find and retain each",
        "// glyph (we want the whole ~7300-icon set kept anyway, since the picker's",
        "// search box can reach any of them at runtime) without needing",
        "// `--no-tree-shake-icons` at build time or a non-const IconData warning.",
        "//",
        "// To regenerate after updating the vendored font: see",
        "// scripts/regenerate_mdi_icons.py.",
        "",
        "import 'package:flutter/widgets.dart';",
        "",
        "const String mdiFontFamily = 'MaterialDesignIcons';",
        "",
        "const Map<String, IconData> mdiIcons = <String, IconData>{",
        *(
            f"  '{name}': IconData({code}, fontFamily: mdiFontFamily),"
            for name, code in matches
        ),
        "};",
        "",
        "/// Looks up an MDI glyph by its camelCase key (e.g. 'accountCash'), or",
        "/// null if the key isn't a known icon.",
        "IconData? mdiIconData(String key) => mdiIcons[key];",
        "",
    ]

    dart_dst = os.path.join(ROOT_DIR, "lib/core/utils/mdi_icons.dart")
    with open(dart_dst, "w") as f:
        f.write("\n".join(lines))
    print(f"Wrote {dart_dst}")


if __name__ == "__main__":
    main()
