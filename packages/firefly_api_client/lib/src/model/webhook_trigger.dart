//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_trigger.g.dart';

class WebhookTrigger extends EnumClass {

  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'ANY')
  static const WebhookTrigger ANY = _$ANY;
  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'STORE_TRANSACTION')
  static const WebhookTrigger STORE_TRANSACTION = _$STORE_TRANSACTION;
  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'UPDATE_TRANSACTION')
  static const WebhookTrigger UPDATE_TRANSACTION = _$UPDATE_TRANSACTION;
  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'DESTROY_TRANSACTION')
  static const WebhookTrigger DESTROY_TRANSACTION = _$DESTROY_TRANSACTION;
  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'STORE_BUDGET')
  static const WebhookTrigger STORE_BUDGET = _$STORE_BUDGET;
  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'UPDATE_BUDGET')
  static const WebhookTrigger UPDATE_BUDGET = _$UPDATE_BUDGET;
  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'DESTROY_BUDGET')
  static const WebhookTrigger DESTROY_BUDGET = _$DESTROY_BUDGET;
  /// The trigger for the webhook.
  @BuiltValueEnumConst(wireName: r'STORE_UPDATE_BUDGET_LIMIT')
  static const WebhookTrigger STORE_UPDATE_BUDGET_LIMIT = _$STORE_UPDATE_BUDGET_LIMIT;

  static Serializer<WebhookTrigger> get serializer => _$webhookTriggerSerializer;

  const WebhookTrigger._(String name): super(name);

  static BuiltSet<WebhookTrigger> get values => _$values;
  static WebhookTrigger valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class WebhookTriggerMixin = Object with _$WebhookTriggerMixin;

