//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/transaction_split_update.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_update.g.dart';

/// TransactionUpdate
///
/// Properties:
/// * [applyRules] - Whether or not to apply rules when submitting transaction.
/// * [fireWebhooks] - Whether or not to fire the webhooks that are related to this event.
/// * [groupTitle] - Title of the transaction if it has been split in more than one piece. Empty otherwise.
/// * [transactions] 
@BuiltValue()
abstract class TransactionUpdate implements Built<TransactionUpdate, TransactionUpdateBuilder> {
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
  BuiltList<TransactionSplitUpdate>? get transactions;

  TransactionUpdate._();

  factory TransactionUpdate([void updates(TransactionUpdateBuilder b)]) = _$TransactionUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionUpdateBuilder b) => b
      ..fireWebhooks = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionUpdate> get serializer => _$TransactionUpdateSerializer();
}

class _$TransactionUpdateSerializer implements PrimitiveSerializer<TransactionUpdate> {
  @override
  final Iterable<Type> types = const [TransactionUpdate, _$TransactionUpdate];

  @override
  final String wireName = r'TransactionUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.transactions != null) {
      yield r'transactions';
      yield serializers.serialize(
        object.transactions,
        specifiedType: const FullType(BuiltList, [FullType(TransactionSplitUpdate)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType.nullable(BuiltList, [FullType(TransactionSplitUpdate)]),
          ) as BuiltList<TransactionSplitUpdate>?;
          if (valueDes == null) continue;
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
  TransactionUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionUpdateBuilder();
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

