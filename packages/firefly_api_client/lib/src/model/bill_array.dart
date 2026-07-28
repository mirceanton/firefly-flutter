//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/bill_read.dart';
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bill_array.g.dart';

/// BillArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class BillArray implements Built<BillArray, BillArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<BillRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  BillArray._();

  factory BillArray([void updates(BillArrayBuilder b)]) = _$BillArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BillArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BillArray> get serializer => _$BillArraySerializer();
}

class _$BillArraySerializer implements PrimitiveSerializer<BillArray> {
  @override
  final Iterable<Type> types = const [BillArray, _$BillArray];

  @override
  final String wireName = r'BillArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BillArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(BillRead)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(Meta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BillArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BillArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BillRead)]),
          ) as BuiltList<BillRead>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Meta),
          ) as Meta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BillArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BillArrayBuilder();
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

