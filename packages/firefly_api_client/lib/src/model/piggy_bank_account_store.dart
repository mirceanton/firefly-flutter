//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_account_store.g.dart';

/// PiggyBankAccountStore
///
/// Properties:
/// * [id] - The ID of the account.
/// * [name] - The name of the account.
/// * [currentAmount] - The amount saved currently.
@BuiltValue()
abstract class PiggyBankAccountStore implements Built<PiggyBankAccountStore, PiggyBankAccountStoreBuilder> {
  /// The ID of the account.
  @BuiltValueField(wireName: r'id')
  String? get id;

  /// The name of the account.
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// The amount saved currently.
  @BuiltValueField(wireName: r'current_amount')
  String? get currentAmount;

  PiggyBankAccountStore._();

  factory PiggyBankAccountStore([void updates(PiggyBankAccountStoreBuilder b)]) = _$PiggyBankAccountStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankAccountStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankAccountStore> get serializer => _$PiggyBankAccountStoreSerializer();
}

class _$PiggyBankAccountStoreSerializer implements PrimitiveSerializer<PiggyBankAccountStore> {
  @override
  final Iterable<Type> types = const [PiggyBankAccountStore, _$PiggyBankAccountStore];

  @override
  final String wireName = r'PiggyBankAccountStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankAccountStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield object.id == null ? null : serializers.serialize(
      object.id,
      specifiedType: const FullType.nullable(String),
    );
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
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankAccountStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankAccountStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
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
  PiggyBankAccountStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankAccountStoreBuilder();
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

