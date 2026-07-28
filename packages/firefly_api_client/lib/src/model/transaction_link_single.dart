//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/transaction_link_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_link_single.g.dart';

/// TransactionLinkSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class TransactionLinkSingle implements Built<TransactionLinkSingle, TransactionLinkSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  TransactionLinkRead get data;

  TransactionLinkSingle._();

  factory TransactionLinkSingle([void updates(TransactionLinkSingleBuilder b)]) = _$TransactionLinkSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionLinkSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionLinkSingle> get serializer => _$TransactionLinkSingleSerializer();
}

class _$TransactionLinkSingleSerializer implements PrimitiveSerializer<TransactionLinkSingle> {
  @override
  final Iterable<Type> types = const [TransactionLinkSingle, _$TransactionLinkSingle];

  @override
  final String wireName = r'TransactionLinkSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionLinkSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(TransactionLinkRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionLinkSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionLinkSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransactionLinkRead),
          ) as TransactionLinkRead;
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
  TransactionLinkSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionLinkSingleBuilder();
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

