//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_link_store.g.dart';

/// TransactionLinkStore
///
/// Properties:
/// * [linkTypeId] - The link type ID to use. You can also use the link_type_name field.
/// * [linkTypeName] - The link type name to use. You can also use the link_type_id field.
/// * [inwardId] - The inward transaction transaction_journal_id for the link. This becomes the 'is paid by' transaction of the set.
/// * [outwardId] - The outward transaction transaction_journal_id for the link. This becomes the 'pays for' transaction of the set.
/// * [notes] - Optional. Some notes.
@BuiltValue()
abstract class TransactionLinkStore implements Built<TransactionLinkStore, TransactionLinkStoreBuilder> {
  /// The link type ID to use. You can also use the link_type_name field.
  @BuiltValueField(wireName: r'link_type_id')
  String get linkTypeId;

  /// The link type name to use. You can also use the link_type_id field.
  @BuiltValueField(wireName: r'link_type_name')
  String? get linkTypeName;

  /// The inward transaction transaction_journal_id for the link. This becomes the 'is paid by' transaction of the set.
  @BuiltValueField(wireName: r'inward_id')
  String get inwardId;

  /// The outward transaction transaction_journal_id for the link. This becomes the 'pays for' transaction of the set.
  @BuiltValueField(wireName: r'outward_id')
  String get outwardId;

  /// Optional. Some notes.
  @BuiltValueField(wireName: r'notes')
  String? get notes;

  TransactionLinkStore._();

  factory TransactionLinkStore([void updates(TransactionLinkStoreBuilder b)]) = _$TransactionLinkStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionLinkStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionLinkStore> get serializer => _$TransactionLinkStoreSerializer();
}

class _$TransactionLinkStoreSerializer implements PrimitiveSerializer<TransactionLinkStore> {
  @override
  final Iterable<Type> types = const [TransactionLinkStore, _$TransactionLinkStore];

  @override
  final String wireName = r'TransactionLinkStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionLinkStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'link_type_id';
    yield serializers.serialize(
      object.linkTypeId,
      specifiedType: const FullType(String),
    );
    if (object.linkTypeName != null) {
      yield r'link_type_name';
      yield serializers.serialize(
        object.linkTypeName,
        specifiedType: const FullType(String),
      );
    }
    yield r'inward_id';
    yield serializers.serialize(
      object.inwardId,
      specifiedType: const FullType(String),
    );
    yield r'outward_id';
    yield serializers.serialize(
      object.outwardId,
      specifiedType: const FullType(String),
    );
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionLinkStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionLinkStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'link_type_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.linkTypeId = valueDes;
          break;
        case r'link_type_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.linkTypeName = valueDes;
          break;
        case r'inward_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inwardId = valueDes;
          break;
        case r'outward_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.outwardId = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionLinkStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionLinkStoreBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

