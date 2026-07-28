//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/transaction_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_single.g.dart';

/// TransactionSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class TransactionSingle implements Built<TransactionSingle, TransactionSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  TransactionRead get data;

  TransactionSingle._();

  factory TransactionSingle([void updates(TransactionSingleBuilder b)]) = _$TransactionSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionSingle> get serializer => _$TransactionSingleSerializer();
}

class _$TransactionSingleSerializer implements PrimitiveSerializer<TransactionSingle> {
  @override
  final Iterable<Type> types = const [TransactionSingle, _$TransactionSingle];

  @override
  final String wireName = r'TransactionSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(TransactionRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransactionRead),
          ) as TransactionRead;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionSingleBuilder();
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

