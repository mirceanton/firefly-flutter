//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/transaction_split_store.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_store.g.dart';

/// TransactionStore
///
/// Properties:
/// * [errorIfDuplicateHash] - Break if the submitted transaction exists already.
/// * [applyRules] - Whether or not to apply rules when submitting transaction.
/// * [fireWebhooks] - Whether or not to fire the webhooks that are related to this event.
/// * [groupTitle] - Title of the transaction if it has been split in more than one piece. Empty otherwise.
/// * [transactions] 
@BuiltValue()
abstract class TransactionStore implements Built<TransactionStore, TransactionStoreBuilder> {
  /// Break if the submitted transaction exists already.
  @BuiltValueField(wireName: r'error_if_duplicate_hash')
  bool? get errorIfDuplicateHash;

  /// Whether or not to apply rules when submitting transaction.
  @BuiltValueField(wireName: r'apply_rules')
  bool? get applyRules;

  /// Whether or not to fire the webhooks that are related to this event.
  @BuiltValueField(wireName: r'fire_webhooks')
  bool? get fireWebhooks;

  /// Title of the transaction if it has been split in more than one piece. Empty otherwise.
  @BuiltValueField(wireName: r'group_title')
  String? get groupTitle;

  @BuiltValueField(wireName: r'transactions')
  BuiltList<TransactionSplitStore> get transactions;

  TransactionStore._();

  factory TransactionStore([void updates(TransactionStoreBuilder b)]) = _$TransactionStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionStoreBuilder b) => b
      ..fireWebhooks = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionStore> get serializer => _$TransactionStoreSerializer();
}

class _$TransactionStoreSerializer implements PrimitiveSerializer<TransactionStore> {
  @override
  final Iterable<Type> types = const [TransactionStore, _$TransactionStore];

  @override
  final String wireName = r'TransactionStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.errorIfDuplicateHash != null) {
      yield r'error_if_duplicate_hash';
      yield serializers.serialize(
        object.errorIfDuplicateHash,
        specifiedType: const FullType(bool),
      );
    }
    if (object.applyRules != null) {
      yield r'apply_rules';
      yield serializers.serialize(
        object.applyRules,
        specifiedType: const FullType(bool),
      );
    }
    if (object.fireWebhooks != null) {
      yield r'fire_webhooks';
      yield serializers.serialize(
        object.fireWebhooks,
        specifiedType: const FullType(bool),
      );
    }
    if (object.groupTitle != null) {
      yield r'group_title';
      yield serializers.serialize(
        object.groupTitle,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'transactions';
    yield serializers.serialize(
      object.transactions,
      specifiedType: const FullType(BuiltList, [FullType(TransactionSplitStore)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'error_if_duplicate_hash':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.errorIfDuplicateHash = valueDes;
          break;
        case r'apply_rules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.applyRules = valueDes;
          break;
        case r'fire_webhooks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.fireWebhooks = valueDes;
          break;
        case r'group_title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.groupTitle = valueDes;
          break;
        case r'transactions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TransactionSplitStore)]),
          ) as BuiltList<TransactionSplitStore>;
          result.transactions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionStoreBuilder();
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

