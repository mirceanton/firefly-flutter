//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tag_model_store.g.dart';

/// TagModelStore
///
/// Properties:
/// * [tag] - The tag
/// * [date] - The date to which the tag is applicable.
/// * [description] 
/// * [latitude] - Latitude of the tag's location, if applicable. Can be used to draw a map.
/// * [longitude] - Latitude of the tag's location, if applicable. Can be used to draw a map.
/// * [zoomLevel] - Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
@BuiltValue()
abstract class TagModelStore implements Built<TagModelStore, TagModelStoreBuilder> {
  /// The tag
  @BuiltValueField(wireName: r'tag')
  String get tag;

  /// The date to which the tag is applicable.
  @BuiltValueField(wireName: r'date')
  Date? get date;

  @BuiltValueField(wireName: r'description')
  String? get description;

  /// Latitude of the tag's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'latitude')
  double? get latitude;

  /// Latitude of the tag's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'longitude')
  double? get longitude;

  /// Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
  @BuiltValueField(wireName: r'zoom_level')
  int? get zoomLevel;

  TagModelStore._();

  factory TagModelStore([void updates(TagModelStoreBuilder b)]) = _$TagModelStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TagModelStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TagModelStore> get serializer => _$TagModelStoreSerializer();
}

class _$TagModelStoreSerializer implements PrimitiveSerializer<TagModelStore> {
  @override
  final Iterable<Type> types = const [TagModelStore, _$TagModelStore];

  @override
  final String wireName = r'TagModelStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TagModelStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'tag';
    yield serializers.serialize(
      object.tag,
      specifiedType: const FullType(String),
    );
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.latitude != null) {
      yield r'latitude';
      yield serializers.serialize(
        object.latitude,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.longitude != null) {
      yield r'longitude';
      yield serializers.serialize(
        object.longitude,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.zoomLevel != null) {
      yield r'zoom_level';
      yield serializers.serialize(
        object.zoomLevel,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TagModelStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TagModelStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'tag':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tag = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.date = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'latitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.latitude = valueDes;
          break;
        case r'longitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.longitude = valueDes;
          break;
        case r'zoom_level':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.zoomLevel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TagModelStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TagModelStoreBuilder();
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

