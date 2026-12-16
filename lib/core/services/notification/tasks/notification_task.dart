/// Contract for a pluggable local notification scheduling/checking task.
abstract class NotificationTask {
  Future<void> execute();
}
