//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_delivery.g.dart';

class WebhookDelivery extends EnumClass {

  /// Format of the delivered response.
  @BuiltValueEnumConst(wireName: r'JSON')
  static const WebhookDelivery JSON = _$JSON;

  static Serializer<WebhookDelivery> get serializer => _$webhookDeliverySerializer;

  const WebhookDelivery._(String name): super(name);

  static BuiltSet<WebhookDelivery> get values => _$values;
  static WebhookDelivery valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class WebhookDeliveryMixin = Object with _$WebhookDeliveryMixin;

