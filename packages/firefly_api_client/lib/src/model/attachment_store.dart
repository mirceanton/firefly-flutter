//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/attachable_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attachment_store.g.dart';

/// AttachmentStore
///
/// Properties:
/// * [filename] 
/// * [attachableType] 
/// * [attachableId] - ID of the model this attachment is linked to.
/// * [title] 
/// * [notes] 
@BuiltValue()
abstract class AttachmentStore implements Built<AttachmentStore, AttachmentStoreBuilder> {
  @BuiltValueField(wireName: r'filename')
  String get filename;

  @BuiltValueField(wireName: r'attachable_type')
  AttachableType get attachableType;
  // enum attachableTypeEnum {  Account,  Budget,  Bill,  TransactionJournal,  PiggyBank,  Tag,  Category,  };

  /// ID of the model this attachment is linked to.
  @BuiltValueField(wireName: r'attachable_id')
  String get attachableId;

  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  AttachmentStore._();

  factory AttachmentStore([void updates(AttachmentStoreBuilder b)]) = _$AttachmentStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttachmentStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttachmentStore> get serializer => _$AttachmentStoreSerializer();
}

class _$AttachmentStoreSerializer implements PrimitiveSerializer<AttachmentStore> {
  @override
  final Iterable<Type> types = const [AttachmentStore, _$AttachmentStore];

  @override
  final String wireName = r'AttachmentStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttachmentStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'filename';
    yield serializers.serialize(
      object.filename,
      specifiedType: const FullType(String),
    );
    yield r'attachable_type';
    yield serializers.serialize(
      object.attachableType,
      specifiedType: const FullType(AttachableType),
    );
    yield r'attachable_id';
    yield serializers.serialize(
      object.attachableId,
      specifiedType: const FullType(String),
    );
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AttachmentStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttachmentStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'filename':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.filename = valueDes;
          break;
        case r'attachable_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AttachableType),
          ) as AttachableType;
          result.attachableType = valueDes;
          break;
        case r'attachable_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.attachableId = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AttachmentStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttachmentStoreBuilder();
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

