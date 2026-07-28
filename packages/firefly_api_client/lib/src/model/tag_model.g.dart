// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_model.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TagModel extends TagModel {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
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

  factory _$TagModel([void Function(TagModelBuilder)? updates]) =>
      (TagModelBuilder()..update(updates))._build();

  _$TagModel._(
      {this.createdAt,
      this.updatedAt,
      required this.tag,
      this.date,
      this.description,
      this.latitude,
      this.longitude,
      this.zoomLevel})
      : super._();
  @override
  TagModel rebuild(void Function(TagModelBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TagModelBuilder toBuilder() => TagModelBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TagModel &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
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
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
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
    return (newBuiltValueToStringHelper(r'TagModel')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('tag', tag)
          ..add('date', date)
          ..add('description', description)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('zoomLevel', zoomLevel))
        .toString();
  }
}

class TagModelBuilder implements Builder<TagModel, TagModelBuilder> {
  _$TagModel? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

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

  TagModelBuilder() {
    TagModel._defaults(this);
  }

  TagModelBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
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
  void replace(TagModel other) {
    _$v = other as _$TagModel;
  }

  @override
  void update(void Function(TagModelBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TagModel build() => _build();

  _$TagModel _build() {
    final _$result = _$v ??
        _$TagModel._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          tag: BuiltValueNullFieldError.checkNotNull(tag, r'TagModel', 'tag'),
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
