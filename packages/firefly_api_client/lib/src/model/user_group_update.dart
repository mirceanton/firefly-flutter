//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_group_update.g.dart';

/// UserGroupUpdate
///
/// Properties:
/// * [title] - A descriptive title for the user group.
/// * [primaryCurrencyId] - Use either primary_currency_id or primary_currency_code. This will set the primary currency for the user group ('financial administration').
/// * [primaryCurrencyCode] - Use either primary_currency_id or primary_currency_code. This will set the primary currency for the user group ('financial administration').
@BuiltValue()
abstract class UserGroupUpdate implements Built<UserGroupUpdate, UserGroupUpdateBuilder> {
  /// A descriptive title for the user group.
  @BuiltValueField(wireName: r'title')
  String get title;

  /// Use either primary_currency_id or primary_currency_code. This will set the primary currency for the user group ('financial administration').
  @BuiltValueField(wireName: r'primary_currency_id')
  String? get primaryCurrencyId;

  /// Use either primary_currency_id or primary_currency_code. This will set the primary currency for the user group ('financial administration').
  @BuiltValueField(wireName: r'primary_currency_code')
  String? get primaryCurrencyCode;

  UserGroupUpdate._();

  factory UserGroupUpdate([void updates(UserGroupUpdateBuilder b)]) = _$UserGroupUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserGroupUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserGroupUpdate> get serializer => _$UserGroupUpdateSerializer();
}

class _$UserGroupUpdateSerializer implements PrimitiveSerializer<UserGroupUpdate> {
  @override
  final Iterable<Type> types = const [UserGroupUpdate, _$UserGroupUpdate];

  @override
  final String wireName = r'UserGroupUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserGroupUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.primaryCurrencyId != null) {
      yield r'primary_currency_id';
      yield serializers.serialize(
        object.primaryCurrencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyCode != null) {
      yield r'primary_currency_code';
      yield serializers.serialize(
        object.primaryCurrencyCode,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UserGroupUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserGroupUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'primary_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyId = valueDes;
          break;
        case r'primary_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UserGroupUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserGroupUpdateBuilder();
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

