//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/page_link.dart';
import 'package:firefly_api_client/src/model/user_group_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_group_array.g.dart';

/// UserGroupArray
///
/// Properties:
/// * [data] 
/// * [meta] 
/// * [links] 
@BuiltValue()
abstract class UserGroupArray implements Built<UserGroupArray, UserGroupArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<UserGroupRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  @BuiltValueField(wireName: r'links')
  PageLink get links;

  UserGroupArray._();

  factory UserGroupArray([void updates(UserGroupArrayBuilder b)]) = _$UserGroupArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserGroupArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserGroupArray> get serializer => _$UserGroupArraySerializer();
}

class _$UserGroupArraySerializer implements PrimitiveSerializer<UserGroupArray> {
  @override
  final Iterable<Type> types = const [UserGroupArray, _$UserGroupArray];

  @override
  final String wireName = r'UserGroupArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserGroupArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(UserGroupRead)]),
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
    UserGroupArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserGroupArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(UserGroupRead)]),
          ) as BuiltList<UserGroupRead>;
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
  UserGroupArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserGroupArrayBuilder();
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

