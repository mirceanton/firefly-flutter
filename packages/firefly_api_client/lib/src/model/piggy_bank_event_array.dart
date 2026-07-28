//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/piggy_bank_event_read.dart';
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/page_link.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_event_array.g.dart';

/// PiggyBankEventArray
///
/// Properties:
/// * [data] 
/// * [meta] 
/// * [links] 
@BuiltValue()
abstract class PiggyBankEventArray implements Built<PiggyBankEventArray, PiggyBankEventArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<PiggyBankEventRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  @BuiltValueField(wireName: r'links')
  PageLink get links;

  PiggyBankEventArray._();

  factory PiggyBankEventArray([void updates(PiggyBankEventArrayBuilder b)]) = _$PiggyBankEventArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankEventArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankEventArray> get serializer => _$PiggyBankEventArraySerializer();
}

class _$PiggyBankEventArraySerializer implements PrimitiveSerializer<PiggyBankEventArray> {
  @override
  final Iterable<Type> types = const [PiggyBankEventArray, _$PiggyBankEventArray];

  @override
  final String wireName = r'PiggyBankEventArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankEventArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(PiggyBankEventRead)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(Meta),
    );
    yield r'links';
    yield serializers.serialize(
      object.links,
      specifiedType: const FullType(PageLink),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankEventArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankEventArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(PiggyBankEventRead)]),
          ) as BuiltList<PiggyBankEventRead>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Meta),
          ) as Meta;
          result.meta.replace(valueDes);
          break;
        case r'links':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PageLink),
          ) as PageLink;
          result.links.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PiggyBankEventArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankEventArrayBuilder();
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

