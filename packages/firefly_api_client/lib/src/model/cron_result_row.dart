//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cron_result_row.g.dart';

/// CronResultRow
///
/// Properties:
/// * [jobFired] - This value tells you if this specific cron job actually fired. It may not fire. Some cron jobs only fire every 24 hours, for example. 
/// * [jobSucceeded] - This value tells you if this specific cron job actually did something. The job may fire but not change anything. 
/// * [jobErrored] - If the cron job ran into some kind of an error, this value will be true.
/// * [message] - If the cron job ran into some kind of an error, this value will be the error message. The success message if the job actually ran OK. 
@BuiltValue()
abstract class CronResultRow implements Built<CronResultRow, CronResultRowBuilder> {
  /// This value tells you if this specific cron job actually fired. It may not fire. Some cron jobs only fire every 24 hours, for example. 
  @BuiltValueField(wireName: r'job_fired')
  bool? get jobFired;

  /// This value tells you if this specific cron job actually did something. The job may fire but not change anything. 
  @BuiltValueField(wireName: r'job_succeeded')
  bool? get jobSucceeded;

  /// If the cron job ran into some kind of an error, this value will be true.
  @BuiltValueField(wireName: r'job_errored')
  bool? get jobErrored;

  /// If the cron job ran into some kind of an error, this value will be the error message. The success message if the job actually ran OK. 
  @BuiltValueField(wireName: r'message')
  String? get message;

  CronResultRow._();

  factory CronResultRow([void updates(CronResultRowBuilder b)]) = _$CronResultRow;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CronResultRowBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CronResultRow> get serializer => _$CronResultRowSerializer();
}

class _$CronResultRowSerializer implements PrimitiveSerializer<CronResultRow> {
  @override
  final Iterable<Type> types = const [CronResultRow, _$CronResultRow];

  @override
  final String wireName = r'CronResultRow';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CronResultRow object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.jobFired != null) {
      yield r'job_fired';
      yield serializers.serialize(
        object.jobFired,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.jobSucceeded != null) {
      yield r'job_succeeded';
      yield serializers.serialize(
        object.jobSucceeded,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.jobErrored != null) {
      yield r'job_errored';
      yield serializers.serialize(
        object.jobErrored,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CronResultRow object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CronResultRowBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'job_fired':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.jobFired = valueDes;
          break;
        case r'job_succeeded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.jobSucceeded = valueDes;
          break;
        case r'job_errored':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.jobErrored = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CronResultRow deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CronResultRowBuilder();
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

