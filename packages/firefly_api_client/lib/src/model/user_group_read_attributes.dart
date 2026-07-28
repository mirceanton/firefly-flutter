//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/user_group_read_members.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_group_read_attributes.g.dart';

/// UserGroupReadAttributes
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [inUse] - Is this user group ('financial administration') currently the active administration?
/// * [canSeeMembers] - Can the current user see the members of this user group?
/// * [title] - Title of the user group. By default, it is the same as the user's email address.
/// * [primaryCurrencyId] - Returns the primary currency ID of the user group.
/// * [primaryCurrencyCode] - Returns the primary currency code of the user group.
/// * [primaryCurrencySymbol] - Returns the primary currency symbol of the user group.
/// * [primaryCurrencyDecimalPlaces] - Returns the primary currency decimal places of the user group.
/// * [members] 
@BuiltValue()
abstract class UserGroupReadAttributes implements Built<UserGroupReadAttributes, UserGroupReadAttributesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  /// Is this user group ('financial administration') currently the active administration?
  @BuiltValueField(wireName: r'in_use')
  bool? get inUse;

  /// Can the current user see the members of this user group?
  @BuiltValueField(wireName: r'can_see_members')
  bool? get canSeeMembers;

  /// Title of the user group. By default, it is the same as the user's email address.
  @BuiltValueField(wireName: r'title')
  String? get title;

  /// Returns the primary currency ID of the user group.
  @BuiltValueField(wireName: r'primary_currency_id')
  String? get primaryCurrencyId;

  /// Returns the primary currency code of the user group.
  @BuiltValueField(wireName: r'primary_currency_code')
  String? get primaryCurrencyCode;

  /// Returns the primary currency symbol of the user group.
  @BuiltValueField(wireName: r'primary_currency_symbol')
  String? get primaryCurrencySymbol;

  /// Returns the primary currency decimal places of the user group.
  @BuiltValueField(wireName: r'primary_currency_decimal_places')
  int? get primaryCurrencyDecimalPlaces;

  @BuiltValueField(wireName: r'members')
  BuiltList<UserGroupReadMembers>? get members;

  UserGroupReadAttributes._();

  factory UserGroupReadAttributes([void updates(UserGroupReadAttributesBuilder b)]) = _$UserGroupReadAttributes;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserGroupReadAttributesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserGroupReadAttributes> get serializer => _$UserGroupReadAttributesSerializer();
}

class _$UserGroupReadAttributesSerializer implements PrimitiveSerializer<UserGroupReadAttributes> {
  @override
  final Iterable<Type> types = const [UserGroupReadAttributes, _$UserGroupReadAttributes];

  @override
  final String wireName = r'UserGroupReadAttributes';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserGroupReadAttributes object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.createdAt != null) {
      yield r'created_at';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updated_at';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.inUse != null) {
      yield r'in_use';
      yield serializers.serialize(
        object.inUse,
        specifiedType: const FullType(bool),
      );
    }
    if (object.canSeeMembers != null) {
      yield r'can_see_members';
      yield serializers.serialize(
        object.canSeeMembers,
        specifiedType: const FullType(bool),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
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
    if (object.primaryCurrencySymbol != null) {
      yield r'primary_currency_symbol';
      yield serializers.serialize(
        object.primaryCurrencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyDecimalPlaces != null) {
      yield r'primary_currency_decimal_places';
      yield serializers.serialize(
        object.primaryCurrencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
    if (object.members != null) {
      yield r'members';
      yield serializers.serialize(
        object.members,
        specifiedType: const FullType(BuiltList, [FullType(UserGroupReadMembers)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UserGroupReadAttributes object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserGroupReadAttributesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        case r'in_use':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.inUse = valueDes;
          break;
        case r'can_see_members':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canSeeMembers = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
        case r'primary_currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencySymbol = valueDes;
          break;
        case r'primary_currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.primaryCurrencyDecimalPlaces = valueDes;
          break;
        case r'members':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(UserGroupReadMembers)]),
          ) as BuiltList<UserGroupReadMembers>?;
          if (valueDes == null) continue;
          result.members.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UserGroupReadAttributes deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserGroupReadAttributesBuilder();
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

