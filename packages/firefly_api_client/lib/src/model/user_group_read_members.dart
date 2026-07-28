//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/user_group_read_role.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_group_read_members.g.dart';

/// UserGroupReadMembers
///
/// Properties:
/// * [userId] - The ID of the member.
/// * [userEmail] - The email address of the member
/// * [you] - Is this you? (the current user)
/// * [roles] 
@BuiltValue()
abstract class UserGroupReadMembers implements Built<UserGroupReadMembers, UserGroupReadMembersBuilder> {
  /// The ID of the member.
  @BuiltValueField(wireName: r'user_id')
  String? get userId;

  /// The email address of the member
  @BuiltValueField(wireName: r'user_email')
  String? get userEmail;

  /// Is this you? (the current user)
  @BuiltValueField(wireName: r'you')
  bool? get you;

  @BuiltValueField(wireName: r'roles')
  BuiltSet<UserGroupReadRole>? get roles;

  UserGroupReadMembers._();

  factory UserGroupReadMembers([void updates(UserGroupReadMembersBuilder b)]) = _$UserGroupReadMembers;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserGroupReadMembersBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserGroupReadMembers> get serializer => _$UserGroupReadMembersSerializer();
}

class _$UserGroupReadMembersSerializer implements PrimitiveSerializer<UserGroupReadMembers> {
  @override
  final Iterable<Type> types = const [UserGroupReadMembers, _$UserGroupReadMembers];

  @override
  final String wireName = r'UserGroupReadMembers';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserGroupReadMembers object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.userId != null) {
      yield r'user_id';
      yield serializers.serialize(
        object.userId,
        specifiedType: const FullType(String),
      );
    }
    if (object.userEmail != null) {
      yield r'user_email';
      yield serializers.serialize(
        object.userEmail,
        specifiedType: const FullType(String),
      );
    }
    if (object.you != null) {
      yield r'you';
      yield serializers.serialize(
        object.you,
        specifiedType: const FullType(bool),
      );
    }
    if (object.roles != null) {
      yield r'roles';
      yield serializers.serialize(
        object.roles,
        specifiedType: const FullType(BuiltSet, [FullType(UserGroupReadRole)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UserGroupReadMembers object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserGroupReadMembersBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'user_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.userId = valueDes;
          break;
        case r'user_email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.userEmail = valueDes;
          break;
        case r'you':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.you = valueDes;
          break;
        case r'roles':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltSet, [FullType(UserGroupReadRole)]),
          ) as BuiltSet<UserGroupReadRole>?;
          if (valueDes == null) continue;
          result.roles.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UserGroupReadMembers deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserGroupReadMembersBuilder();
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

