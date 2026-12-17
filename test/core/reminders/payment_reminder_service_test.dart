import 'package:debt_managment_app/core/services/local_database/queries/local_client_balance_queries.dart';
import 'package:debt_managment_app/core/services/reminders/payment_reminder_service.dart';
import 'package:debt_managment_app/core/services/reminders/payment_reminder_status.dart';
import 'package:debt_managment_app/features/settings/domain/entities/app_currency.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';

class _FakeBalanceQueries extends LocalClientBalanceQueries {
  _FakeBalanceQueries(this.row) : super(() => Future<Database>.error('unused'));

  final Map<String, dynamic> row;

  @override
  Future<Map<String, dynamic>> get(int id) async => row;
}

void main() {
  test('PaymentReminderService opens WhatsApp when client has phone and debt', () async {
    Uri? launchedUri;
    String? sharedText;

    final service = PaymentReminderService(
      balanceQueries: _FakeBalanceQueries({
        'id': 1,
        'name': 'أحمد',
        'phone': '+963 911 222 333',
        'remaining': 250.0,
      }),
      urlLauncher: (uri) async {
        launchedUri = uri;
        return true;
      },
      textSharer: (text) async => sharedText = text,
    );

    final status = await service.sendReminder(
      clientId: 1,
      currency: AppCurrency.usd,
      languageCode: 'ar',
    );

    expect(status, PaymentReminderStatus.sent);
    expect(launchedUri, isNotNull);
    expect(launchedUri!.host, 'wa.me');
    expect(launchedUri!.path, '/+963911222333');
    expect(launchedUri!.queryParameters['text'], contains('250'));
    expect(sharedText, isNull);
  });

  test('PaymentReminderService falls back to share sheet when phone is empty', () async {
    String? sharedText;

    final service = PaymentReminderService(
      balanceQueries: _FakeBalanceQueries({
        'id': 2,
        'name': 'Khaled',
        'phone': null,
        'remaining': 120.5,
      }),
      urlLauncher: (_) async => fail('Should not open WhatsApp'),
      textSharer: (text) async => sharedText = text,
    );

    final status = await service.sendReminder(
      clientId: 2,
      currency: AppCurrency.usd,
      languageCode: 'en',
    );

    expect(status, PaymentReminderStatus.sent);
    expect(sharedText, contains('Khaled'));
    expect(sharedText, contains('120.5'));
  });

  test('PaymentReminderService stops cleanly when balance is settled', () async {
    var sentAnything = false;

    final service = PaymentReminderService(
      balanceQueries: _FakeBalanceQueries({
        'id': 3,
        'name': 'Sami',
        'phone': '0911111111',
        'remaining': 0.0,
      }),
      urlLauncher: (_) async {
        sentAnything = true;
        return true;
      },
      textSharer: (_) async => sentAnything = true,
    );

    final status = await service.sendReminder(
      clientId: 3,
      currency: AppCurrency.syp,
      languageCode: 'ar',
    );

    expect(status, PaymentReminderStatus.alreadySettled);
    expect(sentAnything, isFalse);
  });
}
