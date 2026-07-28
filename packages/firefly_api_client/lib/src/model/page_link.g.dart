// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_link.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PageLink extends PageLink {
  @override
  final String? self;
  @override
  final String? first;
  @override
  final String? next;
  @override
  final String? prev;
  @override
  final String? last;

  factory _$PageLink([void Function(PageLinkBuilder)? updates]) =>
      (PageLinkBuilder()..update(updates))._build();

  _$PageLink._({this.self, this.first, this.next, this.prev, this.last})
      : super._();
  @override
  PageLink rebuild(void Function(PageLinkBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PageLinkBuilder toBuilder() => PageLinkBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PageLink &&
        self == other.self &&
        first == other.first &&
        next == other.next &&
        prev == other.prev &&
        last == other.last;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, self.hashCode);
    _$hash = $jc(_$hash, first.hashCode);
    _$hash = $jc(_$hash, next.hashCode);
    _$hash = $jc(_$hash, prev.hashCode);
    _$hash = $jc(_$hash, last.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PageLink')
          ..add('self', self)
          ..add('first', first)
          ..add('next', next)
          ..add('prev', prev)
          ..add('last', last))
        .toString();
  }
}

class PageLinkBuilder implements Builder<PageLink, PageLinkBuilder> {
  _$PageLink? _$v;

  String? _self;
  String? get self => _$this._self;
  set self(String? self) => _$this._self = self;

  String? _first;
  String? get first => _$this._first;
  set first(String? first) => _$this._first = first;

  String? _next;
  String? get next => _$this._next;
  set next(String? next) => _$this._next = next;

  String? _prev;
  String? get prev => _$this._prev;
  set prev(String? prev) => _$this._prev = prev;

  String? _last;
  String? get last => _$this._last;
  set last(String? last) => _$this._last = last;

  PageLinkBuilder() {
    PageLink._defaults(this);
  }

  PageLinkBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _self = $v.self;
      _first = $v.first;
      _next = $v.next;
      _prev = $v.prev;
      _last = $v.last;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PageLink other) {
    _$v = other as _$PageLink;
  }

  @override
  void update(void Function(PageLinkBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PageLink build() => _build();

  _$PageLink _build() {
    final _$result = _$v ??
        _$PageLink._(
          self: self,
          first: first,
          next: next,
          prev: prev,
          last: last,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
