//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_link_update.g.dart';

/// TransactionLinkUpdate
///
/// Properties:
/// * [linkTypeId] - The link type ID to use. Use this field OR use the link_type_name field.
/// * [linkTypeName] - The link type name to use. Use this field OR use the link_type_id field.
/// * [inwardId] - The inward transaction transaction_journal_id for the link. This becomes the 'is paid by' transaction of the set.
/// * [outwardId] - The outward transaction transaction_journal_id for the link. This becomes the 'pays for' transaction of the set.
/// * [notes] - Optional. Some notes. If you submit an empty string the current notes will be removed
@BuiltValue()
abstract class TransactionLinkUpdate implements Built<TransactionLinkUpdate, TransactionLinkUpdateBuilder> {
  /// The link type ID to use. Use this field OR use the link_type_name field.
  @BuiltValueField(wireName: r'link_type_id')
  String? get linkTypeId;

  /// The link type name to use. Use this field OR use the link_type_id field.
  @BuiltValueField(wireName: r'link_type_name')
  String? get linkTypeName;

  /// The inward transaction transaction_journal_id for the link. This becomes the 'is paid by' transaction of the set.
  @BuiltValueField(wireName: r'inward_id')
  String? get inwardId;

  /// The outward transaction transaction_journal_id for the link. This becomes the 'pays for' transaction of the set.
  @BuiltValueField(wireName: r'outward_id')
  String? get outwardId;

  /// Optional. Some notes. If you submit an empty string the current notes will be removed
  @BuiltValueField(wireName: r'notes')
  String? get notes;

  TransactionLinkUpdate._();

  factory TransactionLinkUpdate([void updates(TransactionLinkUpdateBuilder b)]) = _$TransactionLinkUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionLinkUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionLinkUpdate> get serializer => _$TransactionLinkUpdateSerializer();
}

class _$TransactionLinkUpdateSerializer implements PrimitiveSerializer<TransactionLinkUpdate> {
  @override
  final Iterable<Type> types = const [TransactionLinkUpdate, _$TransactionLinkUpdate];

  @override
  final String wireName = r'TransactionLinkUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionLinkUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.linkTypeId != null) {
      yield r'link_type_id';
      yield serializers.serialize(
        object.linkTypeId,
        specifiedType: const FullType(String),
      );
    }
    if (object.linkTypeName != null) {
      yield r'link_type_name';
      yield serializers.serialize(
        object.linkTypeName,
        specifiedType: const FullType(String),
      );
    }
    if (object.inwardId != null) {
      yield r'inward_id';
      yield serializers.serialize(
        object.inwardId,
        specifiedType: const FullType(String),
      );
    }
    if (object.outwardId != null) {
      yield r'outward_id';
      yield serializers.serialize(
        object.outwardId,
        specifiedType: const FullType(String),
      );
    }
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
    TransactionLinkUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionLinkUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'link_type_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inwardId = valueDes;
          break;
        case r'outward_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  TransactionLinkUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionLinkUpdateBuilder();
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

