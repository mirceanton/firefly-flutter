//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_transaction_id.g.dart';

/// AutocompleteTransactionID
///
/// Properties:
/// * [id] - The ID of a transaction journal (basically a single split).
/// * [transactionGroupId] - The ID of the underlying transaction group.
/// * [name] - Transaction description with ID in the name.
/// * [description] - Transaction description with ID in the name.
@BuiltValue()
abstract class AutocompleteTransactionID implements Built<AutocompleteTransactionID, AutocompleteTransactionIDBuilder> {
  /// The ID of a transaction journal (basically a single split).
  @BuiltValueField(wireName: r'id')
  String get id;

  /// The ID of the underlying transaction group.
  @BuiltValueField(wireName: r'transaction_group_id')
  String? get transactionGroupId;

  /// Transaction description with ID in the name.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Transaction description with ID in the name.
  @BuiltValueField(wireName: r'description')
  String get description;

  AutocompleteTransactionID._();

  factory AutocompleteTransactionID([void updates(AutocompleteTransactionIDBuilder b)]) = _$AutocompleteTransactionID;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteTransactionIDBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteTransactionID> get serializer => _$AutocompleteTransactionIDSerializer();
}

class _$AutocompleteTransactionIDSerializer implements PrimitiveSerializer<AutocompleteTransactionID> {
  @override
  final Iterable<Type> types = const [AutocompleteTransactionID, _$AutocompleteTransactionID];

  @override
  final String wireName = r'AutocompleteTransactionID';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteTransactionID object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.transactionGroupId != null) {
      yield r'transaction_group_id';
      yield serializers.serialize(
        object.transactionGroupId,
        specifiedType: const FullType(String),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteTransactionID object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteTransactionIDBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'transaction_group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.transactionGroupId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteTransactionID deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteTransactionIDBuilder();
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

