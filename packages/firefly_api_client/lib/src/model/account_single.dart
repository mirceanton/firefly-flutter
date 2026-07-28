//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/account_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_single.g.dart';

/// AccountSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class AccountSingle implements Built<AccountSingle, AccountSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  AccountRead get data;

  AccountSingle._();

  factory AccountSingle([void updates(AccountSingleBuilder b)]) = _$AccountSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountSingle> get serializer => _$AccountSingleSerializer();
}

class _$AccountSingleSerializer implements PrimitiveSerializer<AccountSingle> {
  @override
  final Iterable<Type> types = const [AccountSingle, _$AccountSingle];

  @override
  final String wireName = r'AccountSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(AccountRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AccountRead),
          ) as AccountRead;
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
  AccountSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountSingleBuilder();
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

