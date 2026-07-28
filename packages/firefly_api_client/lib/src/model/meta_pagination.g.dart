// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_pagination.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MetaPagination extends MetaPagination {
  @override
  final int? total;
  @override
  final int? count;
  @override
  final int? perPage;
  @override
  final int? currentPage;
  @override
  final int? totalPages;

  factory _$MetaPagination([void Function(MetaPaginationBuilder)? updates]) =>
      (MetaPaginationBuilder()..update(updates))._build();

  _$MetaPagination._(
      {this.total, this.count, this.perPage, this.currentPage, this.totalPages})
      : super._();
  @override
  MetaPagination rebuild(void Function(MetaPaginationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MetaPaginationBuilder toBuilder() => MetaPaginationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MetaPagination &&
        total == other.total &&
        count == other.count &&
        perPage == other.perPage &&
        currentPage == other.currentPage &&
        totalPages == other.totalPages;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, perPage.hashCode);
    _$hash = $jc(_$hash, currentPage.hashCode);
    _$hash = $jc(_$hash, totalPages.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MetaPagination')
          ..add('total', total)
          ..add('count', count)
          ..add('perPage', perPage)
          ..add('currentPage', currentPage)
          ..add('totalPages', totalPages))
        .toString();
  }
}

class MetaPaginationBuilder
    implements Builder<MetaPagination, MetaPaginationBuilder> {
  _$MetaPagination? _$v;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _perPage;
  int? get perPage => _$this._perPage;
  set perPage(int? perPage) => _$this._perPage = perPage;

  int? _currentPage;
  int? get currentPage => _$this._currentPage;
  set currentPage(int? currentPage) => _$this._currentPage = currentPage;

  int? _totalPages;
  int? get totalPages => _$this._totalPages;
  set totalPages(int? totalPages) => _$this._totalPages = totalPages;

  MetaPaginationBuilder() {
    MetaPagination._defaults(this);
  }

  MetaPaginationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _total = $v.total;
      _count = $v.count;
      _perPage = $v.perPage;
      _currentPage = $v.currentPage;
      _totalPages = $v.totalPages;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MetaPagination other) {
    _$v = other as _$MetaPagination;
  }

  @override
  void update(void Function(MetaPaginationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MetaPagination build() => _build();

  _$MetaPagination _build() {
    final _$result = _$v ??
        _$MetaPagination._(
          total: total,
          count: count,
          perPage: perPage,
          currentPage: currentPage,
          totalPages: totalPages,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
