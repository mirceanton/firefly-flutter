//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_response.g.dart';

class WebhookResponse extends EnumClass {

  /// Indicator for what Firefly III will deliver to the webhook URL.
  @BuiltValueEnumConst(wireName: r'TRANSACTIONS')
  static const WebhookResponse TRANSACTIONS = _$TRANSACTIONS;
  /// Indicator for what Firefly III will deliver to the webhook URL.
  @BuiltValueEnumConst(wireName: r'ACCOUNTS')
  static const WebhookResponse ACCOUNTS = _$ACCOUNTS;
  /// Indicator for what Firefly III will deliver to the webhook URL.
  @BuiltValueEnumConst(wireName: r'BUDGET')
  static const WebhookResponse BUDGET = _$BUDGET;
  /// Indicator for what Firefly III will deliver to the webhook URL.
  @BuiltValueEnumConst(wireName: r'RELEVANT')
  static const WebhookResponse RELEVANT = _$RELEVANT;
  /// Indicator for what Firefly III will deliver to the webhook URL.
  @BuiltValueEnumConst(wireName: r'NONE')
  static const WebhookResponse NONE = _$NONE;

  static Serializer<WebhookResponse> get serializer => _$webhookResponseSerializer;

  const WebhookResponse._(String name): super(name);

  static BuiltSet<WebhookResponse> get values => _$values;
  static WebhookResponse valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class WebhookResponseMixin = Object with _$WebhookResponseMixin;

