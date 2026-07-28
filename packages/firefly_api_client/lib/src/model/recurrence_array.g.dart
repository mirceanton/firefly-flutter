// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceArray extends RecurrenceArray {
  @override
  final BuiltList<RecurrenceRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$RecurrenceArray([void Function(RecurrenceArrayBuilder)? updates]) =>
      (RecurrenceArrayBuilder()..update(updates))._build();

  _$RecurrenceArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  RecurrenceArray rebuild(void Function(RecurrenceArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceArrayBuilder toBuilder() => RecurrenceArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceArray &&
        data == other.data &&
        meta == other.meta &&
        links == other.links;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurrenceArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class RecurrenceArrayBuilder
    implements Builder<RecurrenceArray, RecurrenceArrayBuilder> {
  _$RecurrenceArray? _$v;

  ListBuilder<RecurrenceRead>? _data;
  ListBuilder<RecurrenceRead> get data =>
      _$this._data ??= ListBuilder<RecurrenceRead>();
  set data(ListBuilder<RecurrenceRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  RecurrenceArrayBuilder() {
    RecurrenceArray._defaults(this);
  }

  RecurrenceArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _links = $v.links.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceArray other) {
    _$v = other as _$RecurrenceArray;
  }

  @override
  void update(void Function(RecurrenceArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceArray build() => _build();

  _$RecurrenceArray _build() {
    _$RecurrenceArray _$result;
    try {
      _$result = _$v ??
          _$RecurrenceArray._(
            data: data.build(),
            meta: meta.build(),
            links: links.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
        _$failedField = 'links';
        links.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurrenceArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
