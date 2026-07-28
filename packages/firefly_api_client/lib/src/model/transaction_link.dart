//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_link.g.dart';

/// TransactionLink
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [linkTypeId] - The link type ID to use. You can also use the link_type_name field.
/// * [linkTypeName] - The link type name to use. You can also use the link_type_id field.
/// * [inwardId] - The inward transaction transaction_journal_id for the link. This becomes the 'is paid by' transaction of the set.
/// * [outwardId] - The outward transaction transaction_journal_id for the link. This becomes the 'pays for' transaction of the set.
/// * [notes] - Optional. Some notes.
@BuiltValue()
abstract class TransactionLink implements Built<TransactionLink, TransactionLinkBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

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

  TransactionLink._();

  factory TransactionLink([void updates(TransactionLinkBuilder b)]) = _$TransactionLink;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionLinkBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionLink> get serializer => _$TransactionLinkSerializer();
}

class _$TransactionLinkSerializer implements PrimitiveSerializer<TransactionLink> {
  @override
  final Iterable<Type> types = const [TransactionLink, _$TransactionLink];

  @override
  final String wireName = r'TransactionLink';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionLink object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.createdAt != null) {
      yield r'created_at';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updated_at';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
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
    TransactionLink object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionLinkBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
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
  TransactionLink deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionLinkBuilder();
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

