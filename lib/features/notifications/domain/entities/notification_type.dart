/// Supported notification categories shown in the notifications center.
///
/// To add a new notification type:
/// 1. Add a value here.
/// 2. Map its visual style in `notification_type_style.dart`.
/// 3. Register a matching `NotificationSource` in `get_it_service.dart`.
enum NotificationType { overdue, backup }
