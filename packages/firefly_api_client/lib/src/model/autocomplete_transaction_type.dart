//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_transaction_type.g.dart';

/// AutocompleteTransactionType
///
/// Properties:
/// * [id] 
/// * [name] - Type of the object found by an auto-complete search.
/// * [type] - Name of the object found by an auto-complete search.
@BuiltValue()
abstract class AutocompleteTransactionType implements Built<AutocompleteTransactionType, AutocompleteTransactionTypeBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Type of the object found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Name of the object found by an auto-complete search.
  @BuiltValueField(wireName: r'type')
  String get type;

  AutocompleteTransactionType._();

  factory AutocompleteTransactionType([void updates(AutocompleteTransactionTypeBuilder b)]) = _$AutocompleteTransactionType;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteTransactionTypeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteTransactionType> get serializer => _$AutocompleteTransactionTypeSerializer();
}

class _$AutocompleteTransactionTypeSerializer implements PrimitiveSerializer<AutocompleteTransactionType> {
  @override
  final Iterable<Type> types = const [AutocompleteTransactionType, _$AutocompleteTransactionType];

  @override
  final String wireName = r'AutocompleteTransactionType';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteTransactionType object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteTransactionType object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteTransactionTypeBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteTransactionType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteTransactionTypeBuilder();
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

