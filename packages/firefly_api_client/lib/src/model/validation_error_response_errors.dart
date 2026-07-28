//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'validation_error_response_errors.g.dart';

/// ValidationErrorResponseErrors
///
/// Properties:
/// * [email] 
/// * [force] 
/// * [blocked] 
/// * [field] 
/// * [role] 
/// * [blockedCode] 
/// * [name] 
/// * [type] 
/// * [iban] 
/// * [start] 
/// * [end] 
/// * [date] 
@BuiltValue()
abstract class ValidationErrorResponseErrors implements Built<ValidationErrorResponseErrors, ValidationErrorResponseErrorsBuilder> {
  @BuiltValueField(wireName: r'email')
  BuiltList<String>? get email;

  @BuiltValueField(wireName: r'force')
  BuiltList<String>? get force;

  @BuiltValueField(wireName: r'blocked')
  BuiltList<String>? get blocked;

  @BuiltValueField(wireName: r'field')
  BuiltList<String>? get field;

  @BuiltValueField(wireName: r'role')
  BuiltList<String>? get role;

  @BuiltValueField(wireName: r'blocked_code')
  BuiltList<String>? get blockedCode;

  @BuiltValueField(wireName: r'name')
  BuiltList<String>? get name;

  @BuiltValueField(wireName: r'type')
  BuiltList<String>? get type;

  @BuiltValueField(wireName: r'iban')
  BuiltList<String>? get iban;

  @BuiltValueField(wireName: r'start')
  BuiltList<String>? get start;

  @BuiltValueField(wireName: r'end')
  BuiltList<String>? get end;

  @BuiltValueField(wireName: r'date')
  BuiltList<String>? get date;

  ValidationErrorResponseErrors._();

  factory ValidationErrorResponseErrors([void updates(ValidationErrorResponseErrorsBuilder b)]) = _$ValidationErrorResponseErrors;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ValidationErrorResponseErrorsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ValidationErrorResponseErrors> get serializer => _$ValidationErrorResponseErrorsSerializer();
}

class _$ValidationErrorResponseErrorsSerializer implements PrimitiveSerializer<ValidationErrorResponseErrors> {
  @override
  final Iterable<Type> types = const [ValidationErrorResponseErrors, _$ValidationErrorResponseErrors];

  @override
  final String wireName = r'ValidationErrorResponseErrors';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ValidationErrorResponseErrors object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.force != null) {
      yield r'force';
      yield serializers.serialize(
        object.force,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.blocked != null) {
      yield r'blocked';
      yield serializers.serialize(
        object.blocked,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.field != null) {
      yield r'field';
      yield serializers.serialize(
        object.field,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.role != null) {
      yield r'role';
      yield serializers.serialize(
        object.role,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.blockedCode != null) {
      yield r'blocked_code';
      yield serializers.serialize(
        object.blockedCode,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.iban != null) {
      yield r'iban';
      yield serializers.serialize(
        object.iban,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.start != null) {
      yield r'start';
      yield serializers.serialize(
        object.start,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.end != null) {
      yield r'end';
      yield serializers.serialize(
        object.end,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ValidationErrorResponseErrors object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ValidationErrorResponseErrorsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.email.replace(valueDes);
          break;
        case r'force':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.force.replace(valueDes);
          break;
        case r'blocked':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.blocked.replace(valueDes);
          break;
        case r'field':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.field.replace(valueDes);
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.role.replace(valueDes);
          break;
        case r'blocked_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.blockedCode.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.name.replace(valueDes);
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.type.replace(valueDes);
          break;
        case r'iban':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.iban.replace(valueDes);
          break;
        case r'start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.start.replace(valueDes);
          break;
        case r'end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.end.replace(valueDes);
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.date.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ValidationErrorResponseErrors deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ValidationErrorResponseErrorsBuilder();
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

