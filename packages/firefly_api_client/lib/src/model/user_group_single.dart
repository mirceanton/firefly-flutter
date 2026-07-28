//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/user_group_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_group_single.g.dart';

/// UserGroupSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class UserGroupSingle implements Built<UserGroupSingle, UserGroupSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  UserGroupRead get data;

  UserGroupSingle._();

  factory UserGroupSingle([void updates(UserGroupSingleBuilder b)]) = _$UserGroupSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserGroupSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserGroupSingle> get serializer => _$UserGroupSingleSerializer();
}

class _$UserGroupSingleSerializer implements PrimitiveSerializer<UserGroupSingle> {
  @override
  final Iterable<Type> types = const [UserGroupSingle, _$UserGroupSingle];

  @override
  final String wireName = r'UserGroupSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserGroupSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(UserGroupRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UserGroupSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserGroupSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserGroupRead),
          ) as UserGroupRead;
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
  UserGroupSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserGroupSingleBuilder();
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

