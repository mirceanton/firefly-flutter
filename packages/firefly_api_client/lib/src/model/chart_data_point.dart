//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'chart_data_point.g.dart';

/// ChartDataPoint
///
/// Properties:
/// * [key] - The key is the label of the value, so for example: '2018-01-01' => 13 or 'Groceries' => -123.
@BuiltValue()
abstract class ChartDataPoint implements Built<ChartDataPoint, ChartDataPointBuilder> {
  /// The key is the label of the value, so for example: '2018-01-01' => 13 or 'Groceries' => -123.
  @BuiltValueField(wireName: r'key')
  String? get key;

  ChartDataPoint._();

  factory ChartDataPoint([void updates(ChartDataPointBuilder b)]) = _$ChartDataPoint;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ChartDataPointBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ChartDataPoint> get serializer => _$ChartDataPointSerializer();
}

class _$ChartDataPointSerializer implements PrimitiveSerializer<ChartDataPoint> {
  @override
  final Iterable<Type> types = const [ChartDataPoint, _$ChartDataPoint];

  @override
  final String wireName = r'ChartDataPoint';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ChartDataPoint object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.key != null) {
      yield r'key';
      yield serializers.serialize(
        object.key,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ChartDataPoint object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ChartDataPointBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.key = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ChartDataPoint deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ChartDataPointBuilder();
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

