/// Purchase lifecycle states emitted to the presentation layer.
enum SupportPurchaseEventType { pending, purchased, error, canceled }

/// Domain event describing an in-app purchase status update.
class SupportPurchaseEvent {
  const SupportPurchaseEvent({
    required this.type,
    this.productId,
    this.message,
  });

  final SupportPurchaseEventType type;
  final String? productId;
  final String? message;
}
