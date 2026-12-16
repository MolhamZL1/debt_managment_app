import 'package:debt_managment_app/core/services/di/get_it_service.dart';
import 'package:debt_managment_app/core/services/local_database/core/local_database_provider.dart';
import 'package:debt_managment_app/core/services/notification/notification_data_service.dart';
import 'package:debt_managment_app/features/notifications/data/repo/notifications_repo_imp.dart';
import 'package:debt_managment_app/features/notifications/data/sources/notification_source.dart';
import 'package:debt_managment_app/features/notifications/data/sources/overdue_notification_source.dart';
import 'package:debt_managment_app/features/notifications/domain/entities/notification_entity.dart';
import 'package:debt_managment_app/features/notifications/domain/entities/notification_type.dart';
import 'package:debt_managment_app/features/notifications/domain/repo/notifications_repo.dart';
import 'package:debt_managment_app/features/notifications/presentation/views/notifications_view.dart';
import 'package:debt_managment_app/features/notifications/presentation/views/widgets/notification_item_card.dart';
import 'package:debt_managment_app/features/notifications/presentation/views/widgets/notifications_empty.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeNotificationDataService extends NotificationDataService {
  _FakeNotificationDataService(this.rows)
    : super(databaseProvider: LocalDatabaseProvider());

  final List<Map<String, dynamic>> rows;

  @override
  Future<List<Map<String, dynamic>>> fetchOverdueClients({
    int minDaysOverdue = 14,
  }) async => rows;
}

class _FakeBackupSource implements NotificationSource {
  @override
  NotificationType get type => NotificationType.backup;

  @override
  Future<List<NotificationEntity>> fetch() async => [
    NotificationEntity(
      id: 9001,
      title: 'نسخة مستحقة',
      body: 'مر أكثر من أسبوعين على آخر نسخة احتياطية.',
      type: NotificationType.backup,
      createdAt: DateTime(2026, 12, 16),
    ),
  ];
}

void main() {
  tearDown(() async {
    await getIt.reset();
  });

  test('NotificationsRepoImp returns empty list when no real alerts exist', () async {
    final repo = NotificationsRepoImp(
      sources: [
        OverdueNotificationSource(
          notificationDataService: _FakeNotificationDataService(const []),
        ),
      ],
    );

    final result = await repo.getNotifications();
    expect(result.isRight(), isTrue);
    result.fold(
      (_) => fail('Expected Right'),
      (items) => expect(items, isEmpty),
    );
  });

  test('NotificationsRepoImp aggregates multiple NotificationSources', () async {
    final repo = NotificationsRepoImp(
      sources: [
        OverdueNotificationSource(
          notificationDataService: _FakeNotificationDataService([
            {'id': 7, 'name': 'أحمد', 'days_since': 20},
          ]),
        ),
        _FakeBackupSource(),
      ],
    );

    final result = await repo.getNotifications();
    result.fold((_) => fail('Expected Right'), (items) {
      expect(items, hasLength(2));
      expect(items[0].type, NotificationType.overdue);
      expect(items[0].clientName, 'أحمد');
      expect(items[1].type, NotificationType.backup);
    });
  });

  testWidgets('NotificationsView renders empty state when no real notifications exist', (
    tester,
  ) async {
    getIt.registerSingleton<NotificationsRepo>(
      NotificationsRepoImp(
        sources: [
          OverdueNotificationSource(
            notificationDataService: _FakeNotificationDataService(const []),
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        home: const NotificationsView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NotificationsEmpty), findsOneWidget);
    expect(find.byType(NotificationItemCard), findsNothing);
  });

  testWidgets('NotificationsView renders real overdue notification cards', (
    tester,
  ) async {
    getIt.registerSingleton<NotificationsRepo>(
      NotificationsRepoImp(
        sources: [
          OverdueNotificationSource(
            notificationDataService: _FakeNotificationDataService([
              {'id': 3, 'name': 'خالد', 'days_since': 18},
            ]),
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        home: const NotificationsView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NotificationsEmpty), findsNothing);
    expect(find.byType(NotificationItemCard), findsOneWidget);
    expect(find.text('18 يوم'), findsOneWidget);
  });
}
