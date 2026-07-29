//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/attachable_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attachment_properties.g.dart';

/// AttachmentProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [attachableType] 
/// * [attachableId] - ID of the model this attachment is linked to.
/// * [hash] - Hash of the file for basic duplicate detection.
/// * [filename] 
/// * [downloadUrl] 
/// * [uploadUrl] 
/// * [title] 
/// * [notes] 
/// * [mime] 
/// * [size] 
@BuiltValue()
abstract class AttachmentProperties implements Built<AttachmentProperties, AttachmentPropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'attachable_type')
  AttachableType? get attachableType;
  // enum attachableTypeEnum {  Account,  Budget,  Bill,  TransactionJournal,  PiggyBank,  Tag,  Category,  };

  /// ID of the model this attachment is linked to.
  @BuiltValueField(wireName: r'attachable_id')
  String? get attachableId;

  /// Hash of the file for basic duplicate detection.
  @BuiltValueField(wireName: r'hash')
  String? get hash;

  @BuiltValueField(wireName: r'filename')
  String? get filename;

  @BuiltValueField(wireName: r'download_url')
  String? get downloadUrl;

  @BuiltValueField(wireName: r'upload_url')
  String? get uploadUrl;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'mime')
  String? get mime;

  @BuiltValueField(wireName: r'size')
  int? get size;

  AttachmentProperties._();

  factory AttachmentProperties([void updates(AttachmentPropertiesBuilder b)]) = _$AttachmentProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttachmentPropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttachmentProperties> get serializer => _$AttachmentPropertiesSerializer();
}

class _$AttachmentPropertiesSerializer implements PrimitiveSerializer<AttachmentProperties> {
  @override
  final Iterable<Type> types = const [AttachmentProperties, _$AttachmentProperties];

  @override
  final String wireName = r'AttachmentProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttachmentProperties object, {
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
    if (object.attachableType != null) {
      yield r'attachable_type';
      yield serializers.serialize(
        object.attachableType,
        specifiedType: const FullType(AttachableType),
      );
    }
    if (object.attachableId != null) {
      yield r'attachable_id';
      yield serializers.serialize(
        object.attachableId,
        specifiedType: const FullType(String),
      );
    }
    if (object.hash != null) {
      yield r'hash';
      yield serializers.serialize(
        object.hash,
        specifiedType: const FullType(String),
      );
    }
    if (object.filename != null) {
      yield r'filename';
      yield serializers.serialize(
        object.filename,
        specifiedType: const FullType(String),
      );
    }
    if (object.downloadUrl != null) {
      yield r'download_url';
      yield serializers.serialize(
        object.downloadUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.uploadUrl != null) {
      yield r'upload_url';
      yield serializers.serialize(
        object.uploadUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mime != null) {
      yield r'mime';
      yield serializers.serialize(
        object.mime,
        specifiedType: const FullType(String),
      );
    }
    if (object.size != null) {
      yield r'size';
      yield serializers.serialize(
        object.size,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AttachmentProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttachmentPropertiesBuilder result,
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
        case r'attachable_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AttachableType),
          ) as AttachableType?;
          if (valueDes == null) continue;
          result.attachableType = valueDes;
          break;
        case r'attachable_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.attachableId = valueDes;
          break;
        case r'hash':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.hash = valueDes;
          break;
        case r'filename':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.filename = valueDes;
          break;
        case r'download_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.downloadUrl = valueDes;
          break;
        case r'upload_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.uploadUrl = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'mime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mime = valueDes;
          break;
        case r'size':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.size = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AttachmentProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttachmentPropertiesBuilder();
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

