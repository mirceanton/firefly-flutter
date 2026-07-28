//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/page_link.dart';
import 'package:firefly_api_client/src/model/piggy_bank_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_array.g.dart';

/// PiggyBankArray
///
/// Properties:
/// * [data] 
/// * [meta] 
/// * [links] 
@BuiltValue()
abstract class PiggyBankArray implements Built<PiggyBankArray, PiggyBankArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<PiggyBankRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  @BuiltValueField(wireName: r'links')
  PageLink get links;

  PiggyBankArray._();

  factory PiggyBankArray([void updates(PiggyBankArrayBuilder b)]) = _$PiggyBankArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankArray> get serializer => _$PiggyBankArraySerializer();
}

class _$PiggyBankArraySerializer implements PrimitiveSerializer<PiggyBankArray> {
  @override
  final Iterable<Type> types = const [PiggyBankArray, _$PiggyBankArray];

  @override
  final String wireName = r'PiggyBankArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(PiggyBankRead)]),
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
    PiggyBankArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(PiggyBankRead)]),
          ) as BuiltList<PiggyBankRead>;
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
  PiggyBankArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankArrayBuilder();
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

