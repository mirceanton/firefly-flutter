//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_account_update.g.dart';

/// PiggyBankAccountUpdate
///
/// Properties:
/// * [accountId] - The ID of the account.
/// * [name] - The name of the account.
/// * [currentAmount] - The amount saved currently.
@BuiltValue()
abstract class PiggyBankAccountUpdate implements Built<PiggyBankAccountUpdate, PiggyBankAccountUpdateBuilder> {
  /// The ID of the account.
  @BuiltValueField(wireName: r'account_id')
  String? get accountId;

  /// The name of the account.
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// The amount saved currently.
  @BuiltValueField(wireName: r'current_amount')
  String? get currentAmount;

  PiggyBankAccountUpdate._();

  factory PiggyBankAccountUpdate([void updates(PiggyBankAccountUpdateBuilder b)]) = _$PiggyBankAccountUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankAccountUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankAccountUpdate> get serializer => _$PiggyBankAccountUpdateSerializer();
}

class _$PiggyBankAccountUpdateSerializer implements PrimitiveSerializer<PiggyBankAccountUpdate> {
  @override
  final Iterable<Type> types = const [PiggyBankAccountUpdate, _$PiggyBankAccountUpdate];

  @override
  final String wireName = r'PiggyBankAccountUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankAccountUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.accountId != null) {
      yield r'account_id';
      yield serializers.serialize(
        object.accountId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.currentAmount != null) {
      yield r'current_amount';
      yield serializers.serialize(
        object.currentAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankAccountUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankAccountUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'account_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'current_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currentAmount = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PiggyBankAccountUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankAccountUpdateBuilder();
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

