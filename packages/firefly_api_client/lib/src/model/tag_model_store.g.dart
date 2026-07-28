// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_model_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TagModelStore extends TagModelStore {
  @override
  final String tag;
  @override
  final Date? date;
  @override
  final String? description;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final int? zoomLevel;

  factory _$TagModelStore([void Function(TagModelStoreBuilder)? updates]) =>
      (TagModelStoreBuilder()..update(updates))._build();

  _$TagModelStore._(
      {required this.tag,
      this.date,
      this.description,
      this.latitude,
      this.longitude,
      this.zoomLevel})
      : super._();
  @override
  TagModelStore rebuild(void Function(TagModelStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TagModelStoreBuilder toBuilder() => TagModelStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TagModelStore &&
        tag == other.tag &&
        date == other.date &&
        description == other.description &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        zoomLevel == other.zoomLevel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tag.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, zoomLevel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TagModelStore')
          ..add('tag', tag)
          ..add('date', date)
          ..add('description', description)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('zoomLevel', zoomLevel))
        .toString();
  }
}

class TagModelStoreBuilder
    implements Builder<TagModelStore, TagModelStoreBuilder> {
  _$TagModelStore? _$v;

  String? _tag;
  String? get tag => _$this._tag;
  set tag(String? tag) => _$this._tag = tag;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  double? _latitude;
  double? get latitude => _$this._latitude;
  set latitude(double? latitude) => _$this._latitude = latitude;

  double? _longitude;
  double? get longitude => _$this._longitude;
  set longitude(double? longitude) => _$this._longitude = longitude;

  int? _zoomLevel;
  int? get zoomLevel => _$this._zoomLevel;
  set zoomLevel(int? zoomLevel) => _$this._zoomLevel = zoomLevel;

  TagModelStoreBuilder() {
    TagModelStore._defaults(this);
  }

  TagModelStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tag = $v.tag;
      _date = $v.date;
      _description = $v.description;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _zoomLevel = $v.zoomLevel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TagModelStore other) {
    _$v = other as _$TagModelStore;
  }

  @override
  void update(void Function(TagModelStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TagModelStore build() => _build();

  _$TagModelStore _build() {
    final _$result = _$v ??
        _$TagModelStore._(
          tag: BuiltValueNullFieldError.checkNotNull(
              tag, r'TagModelStore', 'tag'),
          date: date,
          description: description,
          latitude: latitude,
          longitude: longitude,
          zoomLevel: zoomLevel,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
