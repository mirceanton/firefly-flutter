//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/user_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_single.g.dart';

/// UserSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class UserSingle implements Built<UserSingle, UserSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  UserRead get data;

  UserSingle._();

  factory UserSingle([void updates(UserSingleBuilder b)]) = _$UserSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserSingle> get serializer => _$UserSingleSerializer();
}

class _$UserSingleSerializer implements PrimitiveSerializer<UserSingle> {
  @override
  final Iterable<Type> types = const [UserSingle, _$UserSingle];

  @override
  final String wireName = r'UserSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(UserRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UserSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserRead),
          ) as UserRead;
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
  UserSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserSingleBuilder();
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

