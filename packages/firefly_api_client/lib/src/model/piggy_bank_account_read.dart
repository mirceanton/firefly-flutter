//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_account_read.g.dart';

/// PiggyBankAccountRead
///
/// Properties:
/// * [accountId] - The ID of the account.
/// * [name] 
/// * [currentAmount] 
/// * [pcCurrentAmount] - If convertToPrimary is on, this will show the amount in the primary currency.
@BuiltValue()
abstract class PiggyBankAccountRead implements Built<PiggyBankAccountRead, PiggyBankAccountReadBuilder> {
  /// The ID of the account.
  @BuiltValueField(wireName: r'account_id')
  String? get accountId;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'current_amount')
  String? get currentAmount;

  /// If convertToPrimary is on, this will show the amount in the primary currency.
  @BuiltValueField(wireName: r'pc_current_amount')
  String? get pcCurrentAmount;

  PiggyBankAccountRead._();

  factory PiggyBankAccountRead([void updates(PiggyBankAccountReadBuilder b)]) = _$PiggyBankAccountRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankAccountReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankAccountRead> get serializer => _$PiggyBankAccountReadSerializer();
}

class _$PiggyBankAccountReadSerializer implements PrimitiveSerializer<PiggyBankAccountRead> {
  @override
  final Iterable<Type> types = const [PiggyBankAccountRead, _$PiggyBankAccountRead];

  @override
  final String wireName = r'PiggyBankAccountRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankAccountRead object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.accountId != null) {
      yield r'account_id';
      yield serializers.serialize(
        object.accountId,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.currentAmount != null) {
      yield r'current_amount';
      yield serializers.serialize(
        object.currentAmount,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcCurrentAmount != null) {
      yield r'pc_current_amount';
      yield serializers.serialize(
        object.pcCurrentAmount,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankAccountRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankAccountReadBuilder result,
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
        case r'pc_current_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcCurrentAmount = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PiggyBankAccountRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankAccountReadBuilder();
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

