//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'internal_exception_response.g.dart';

/// InternalExceptionResponse
///
/// Properties:
/// * [message] 
/// * [exception] 
@BuiltValue()
abstract class InternalExceptionResponse implements Built<InternalExceptionResponse, InternalExceptionResponseBuilder> {
  @BuiltValueField(wireName: r'message')
  String? get message;

  @BuiltValueField(wireName: r'exception')
  String? get exception;

  InternalExceptionResponse._();

  factory InternalExceptionResponse([void updates(InternalExceptionResponseBuilder b)]) = _$InternalExceptionResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InternalExceptionResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InternalExceptionResponse> get serializer => _$InternalExceptionResponseSerializer();
}

class _$InternalExceptionResponseSerializer implements PrimitiveSerializer<InternalExceptionResponse> {
  @override
  final Iterable<Type> types = const [InternalExceptionResponse, _$InternalExceptionResponse];

  @override
  final String wireName = r'InternalExceptionResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InternalExceptionResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType(String),
      );
    }
    if (object.exception != null) {
      yield r'exception';
      yield serializers.serialize(
        object.exception,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    InternalExceptionResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required InternalExceptionResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.message = valueDes;
          break;
        case r'exception':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.exception = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InternalExceptionResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InternalExceptionResponseBuilder();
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

