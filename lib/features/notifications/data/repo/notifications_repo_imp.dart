import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repo/notifications_repo.dart';
import '../sources/notification_source.dart';

/// Aggregates real notifications from all registered [NotificationSource]s.
class NotificationsRepoImp implements NotificationsRepo {
  const NotificationsRepoImp({required this.sources});

  final List<NotificationSource> sources;

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    try {
      final notifications = <NotificationEntity>[];
      for (final source in sources) {
        notifications.addAll(await source.fetch());
      }
      return Right(notifications);
    } catch (_) {
      return const Left(
        ServerFailure(errMessage: 'حدث خطأ أثناء تحميل الإشعارات'),
      );
    }
  }
}
