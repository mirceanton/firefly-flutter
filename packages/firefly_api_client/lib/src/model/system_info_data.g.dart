// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_info_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SystemInfoData extends SystemInfoData {
  @override
  final String? version;
  @override
  final String? apiVersion;
  @override
  final String? phpVersion;
  @override
  final String? os;
  @override
  final String? driver;

  factory _$SystemInfoData([void Function(SystemInfoDataBuilder)? updates]) =>
      (SystemInfoDataBuilder()..update(updates))._build();

  _$SystemInfoData._(
      {this.version, this.apiVersion, this.phpVersion, this.os, this.driver})
      : super._();
  @override
  SystemInfoData rebuild(void Function(SystemInfoDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SystemInfoDataBuilder toBuilder() => SystemInfoDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SystemInfoData &&
        version == other.version &&
        apiVersion == other.apiVersion &&
        phpVersion == other.phpVersion &&
        os == other.os &&
        driver == other.driver;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, apiVersion.hashCode);
    _$hash = $jc(_$hash, phpVersion.hashCode);
    _$hash = $jc(_$hash, os.hashCode);
    _$hash = $jc(_$hash, driver.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SystemInfoData')
          ..add('version', version)
          ..add('apiVersion', apiVersion)
          ..add('phpVersion', phpVersion)
          ..add('os', os)
          ..add('driver', driver))
        .toString();
  }
}

class SystemInfoDataBuilder
    implements Builder<SystemInfoData, SystemInfoDataBuilder> {
  _$SystemInfoData? _$v;

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  String? _apiVersion;
  String? get apiVersion => _$this._apiVersion;
  set apiVersion(String? apiVersion) => _$this._apiVersion = apiVersion;

  String? _phpVersion;
  String? get phpVersion => _$this._phpVersion;
  set phpVersion(String? phpVersion) => _$this._phpVersion = phpVersion;

  String? _os;
  String? get os => _$this._os;
  set os(String? os) => _$this._os = os;

  String? _driver;
  String? get driver => _$this._driver;
  set driver(String? driver) => _$this._driver = driver;

  SystemInfoDataBuilder() {
    SystemInfoData._defaults(this);
  }

  SystemInfoDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _apiVersion = $v.apiVersion;
      _phpVersion = $v.phpVersion;
      _os = $v.os;
      _driver = $v.driver;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SystemInfoData other) {
    _$v = other as _$SystemInfoData;
  }

  @override
  void update(void Function(SystemInfoDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SystemInfoData build() => _build();

  _$SystemInfoData _build() {
    final _$result = _$v ??
        _$SystemInfoData._(
          version: version,
          apiVersion: apiVersion,
          phpVersion: phpVersion,
          os: os,
          driver: driver,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
