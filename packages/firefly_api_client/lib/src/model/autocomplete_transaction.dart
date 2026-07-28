//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_transaction.g.dart';

/// AutocompleteTransaction
///
/// Properties:
/// * [id] - The ID of a transaction journal (basically a single split).
/// * [transactionGroupId] - The ID of the underlying transaction group.
/// * [name] - Transaction description
/// * [description] - Transaction description
@BuiltValue()
abstract class AutocompleteTransaction implements Built<AutocompleteTransaction, AutocompleteTransactionBuilder> {
  /// The ID of a transaction journal (basically a single split).
  @BuiltValueField(wireName: r'id')
  String get id;

  /// The ID of the underlying transaction group.
  @BuiltValueField(wireName: r'transaction_group_id')
  String? get transactionGroupId;

  /// Transaction description
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Transaction description
  @BuiltValueField(wireName: r'description')
  String get description;

  AutocompleteTransaction._();

  factory AutocompleteTransaction([void updates(AutocompleteTransactionBuilder b)]) = _$AutocompleteTransaction;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteTransactionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteTransaction> get serializer => _$AutocompleteTransactionSerializer();
}

class _$AutocompleteTransactionSerializer implements PrimitiveSerializer<AutocompleteTransaction> {
  @override
  final Iterable<Type> types = const [AutocompleteTransaction, _$AutocompleteTransaction];

  @override
  final String wireName = r'AutocompleteTransaction';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteTransaction object, {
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
    AutocompleteTransaction object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteTransactionBuilder result,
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
  AutocompleteTransaction deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteTransactionBuilder();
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

