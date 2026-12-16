import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/notification_entity.dart';

/// Contract for loading real in-app notifications.
abstract class NotificationsRepo {
  Future<Either<Failure, List<NotificationEntity>>> getNotifications();
}
