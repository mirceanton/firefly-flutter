//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/account_read.dart';
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_array.g.dart';

/// AccountArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class AccountArray implements Built<AccountArray, AccountArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<AccountRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  AccountArray._();

  factory AccountArray([void updates(AccountArrayBuilder b)]) = _$AccountArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountArray> get serializer => _$AccountArraySerializer();
}

class _$AccountArraySerializer implements PrimitiveSerializer<AccountArray> {
  @override
  final Iterable<Type> types = const [AccountArray, _$AccountArray];

  @override
  final String wireName = r'AccountArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(AccountRead)]),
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
    AccountArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AccountRead)]),
          ) as BuiltList<AccountRead>;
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
  AccountArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountArrayBuilder();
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

