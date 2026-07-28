//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/piggy_bank_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_single.g.dart';

/// PiggyBankSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class PiggyBankSingle implements Built<PiggyBankSingle, PiggyBankSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  PiggyBankRead get data;

  PiggyBankSingle._();

  factory PiggyBankSingle([void updates(PiggyBankSingleBuilder b)]) = _$PiggyBankSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankSingle> get serializer => _$PiggyBankSingleSerializer();
}

class _$PiggyBankSingleSerializer implements PrimitiveSerializer<PiggyBankSingle> {
  @override
  final Iterable<Type> types = const [PiggyBankSingle, _$PiggyBankSingle];

  @override
  final String wireName = r'PiggyBankSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(PiggyBankRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PiggyBankRead),
          ) as PiggyBankRead;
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
  PiggyBankSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankSingleBuilder();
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

