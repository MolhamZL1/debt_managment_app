// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ar';

  static String m0(from, to) => "من ${from} إلى ${to}";

  static String m1(current, total) => "صفحة ${current} من ${total}";

  static String m2(name, appName, amount) =>
      "مرحباً ${name}،\nنود تذكيرك بلطف أن الرصيد المتبقي (دين) في حسابك لدى ${appName} هو ${amount}.\nشاكرين تفهمك وتعاونك.";

  static String m3(name, debts, payments, balance) =>
      "مرحباً ${name}،\nملخص حسابك في تطبيق سجّلها:\n• إجمالي الديون: ${debts}\n• إجمالي الدفعات: ${payments}\n• الرصيد الصافي: ${balance}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "Sign_in": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
        "aboutUs": MessageLookupByLibrary.simpleMessage("من نحن"),
        "aboutUsSubtitle": MessageLookupByLibrary.simpleMessage(
            "فكرة التطبيق ورسالتنا ومعلومات التواصل"),
        "accountStatement": MessageLookupByLibrary.simpleMessage("كشف الحساب"),
        "addClientFailed":
            MessageLookupByLibrary.simpleMessage("فشلت إضافة العميل"),
        "addClientSubtitle":
            MessageLookupByLibrary.simpleMessage("تسجيل عميل لمتابعة ديونه"),
        "addDebtFailed":
            MessageLookupByLibrary.simpleMessage("فشل إضافة الدين"),
        "addDebtSubtitle":
            MessageLookupByLibrary.simpleMessage("تسجيل دين جديد لعميل"),
        "addNewClient": MessageLookupByLibrary.simpleMessage("إضافة عميل جديد"),
        "addNewDebt": MessageLookupByLibrary.simpleMessage("إضافة دين جديد"),
        "addNewPayment":
            MessageLookupByLibrary.simpleMessage("إضافة دفعة جديدة"),
        "addPaymentFailed":
            MessageLookupByLibrary.simpleMessage("فشل إضافة دفعة"),
        "addPaymentSubtitle":
            MessageLookupByLibrary.simpleMessage("تسجيل دفعة جديدة لعميل"),
        "address": MessageLookupByLibrary.simpleMessage("العنوان"),
        "addressColumn": MessageLookupByLibrary.simpleMessage("العنوان"),
        "all": MessageLookupByLibrary.simpleMessage("الكل"),
        "amount": MessageLookupByLibrary.simpleMessage("المبلغ"),
        "amountColumn": MessageLookupByLibrary.simpleMessage("المبلغ"),
        "appName": MessageLookupByLibrary.simpleMessage("سجّلها"),
        "appearance": MessageLookupByLibrary.simpleMessage("المظهر"),
        "backupRemindersSection":
            MessageLookupByLibrary.simpleMessage("تذكير النسخ الاحتياطي"),
        "backupResponsibility":
            MessageLookupByLibrary.simpleMessage("مسؤولية النسخ الاحتياطي"),
        "backupResponsibilityBody": MessageLookupByLibrary.simpleMessage(
            "قد يؤدي حذف التطبيق أو بياناته من إعدادات النظام إلى حذف السجلات المحلية."),
        "balance": MessageLookupByLibrary.simpleMessage("الرصيد"),
        "balanceColumn": MessageLookupByLibrary.simpleMessage("الرصيد"),
        "brandMission": MessageLookupByLibrary.simpleMessage(
            "نساعد الأفراد وأصحاب الأعمال الصغيرة على تسجيل الديون والدفعات بسرعة، ومتابعة الأرصدة بوضوح وبدون تعقيد."),
        "brandTagline": MessageLookupByLibrary.simpleMessage(
            "إدارة الديون والمدفوعات ببساطة"),
        "brandValueArabicUi":
            MessageLookupByLibrary.simpleMessage("واجهة عربية بسيطة"),
        "brandValueClearNumbers":
            MessageLookupByLibrary.simpleMessage("أرقام واضحة وسهلة المراجعة"),
        "brandValueOffline":
            MessageLookupByLibrary.simpleMessage("عمل محلي دون إنترنت"),
        "brandValuePrivacy":
            MessageLookupByLibrary.simpleMessage("الخصوصية أولاً"),
        "call": MessageLookupByLibrary.simpleMessage("اتصال"),
        "cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
        "chooseClientValidation":
            MessageLookupByLibrary.simpleMessage("يرجى اختيار عميل من القائمة"),
        "clear": MessageLookupByLibrary.simpleMessage("صافي"),
        "clearField": MessageLookupByLibrary.simpleMessage("مسح"),
        "client": MessageLookupByLibrary.simpleMessage("العميل"),
        "clientAccountStatement":
            MessageLookupByLibrary.simpleMessage("كشف حساب عميل"),
        "clientAddedSuccessfully":
            MessageLookupByLibrary.simpleMessage("تمت إضافة العميل بنجاح"),
        "clientAlreadySettled": MessageLookupByLibrary.simpleMessage(
            "قام هذا العميل بتسديد كامل رصيده."),
        "clientDeletedSuccessfully":
            MessageLookupByLibrary.simpleMessage("تم حذف العميل بنجاح"),
        "clientName": MessageLookupByLibrary.simpleMessage("اسم العميل"),
        "clientNameColumn": MessageLookupByLibrary.simpleMessage("اسم العميل"),
        "clientSearchError":
            MessageLookupByLibrary.simpleMessage("حدث خطأ أثناء البحث"),
        "clientUnit": MessageLookupByLibrary.simpleMessage("عميل"),
        "clientUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
            "تم تحديث بيانات العميل بنجاح"),
        "clients": MessageLookupByLibrary.simpleMessage("العملاء"),
        "confirmDelete": MessageLookupByLibrary.simpleMessage("تأكيد الحذف"),
        "contactUs": MessageLookupByLibrary.simpleMessage("تواصل معنا"),
        "contactUsWhatsapp":
            MessageLookupByLibrary.simpleMessage("تواصل معنا على واتساب"),
        "creditBalance": MessageLookupByLibrary.simpleMessage("له رصيد"),
        "currencyColumn": MessageLookupByLibrary.simpleMessage("العملة"),
        "currencySyp": MessageLookupByLibrary.simpleMessage("ل.س"),
        "currentDebtColumn":
            MessageLookupByLibrary.simpleMessage("الرصيد المتبقي (دين)"),
        "darkModeEnabled":
            MessageLookupByLibrary.simpleMessage("الوضع الداكن مفعل"),
        "dateColumn": MessageLookupByLibrary.simpleMessage("التاريخ"),
        "dateRange": MessageLookupByLibrary.simpleMessage("الفترة الزمنية"),
        "debt": MessageLookupByLibrary.simpleMessage("دين"),
        "debtSavedSuccessfully":
            MessageLookupByLibrary.simpleMessage("تم حفظ الدين بنجاح"),
        "debts": MessageLookupByLibrary.simpleMessage("ديون"),
        "delete": MessageLookupByLibrary.simpleMessage("حذف"),
        "deleteClientQuestion": MessageLookupByLibrary.simpleMessage(
            "هل أنت متأكد من حذف هذا العميل؟"),
        "edit": MessageLookupByLibrary.simpleMessage("تعديل"),
        "editClientInfo":
            MessageLookupByLibrary.simpleMessage("تعديل بيانات العميل"),
        "emptyHomeSubtitle": MessageLookupByLibrary.simpleMessage(
            "ابدأ بإضافة أول عميل أو أول دين\nعن طريق الضغط على زر (+) في الاسفل ."),
        "emptyHomeTitle":
            MessageLookupByLibrary.simpleMessage("أهلاً بك في تطبيق سجلها"),
        "exportReport": MessageLookupByLibrary.simpleMessage("تصدير التقرير"),
        "exportStatement":
            MessageLookupByLibrary.simpleMessage("تصدير كشف الحساب"),
        "formatExcel": MessageLookupByLibrary.simpleMessage("Excel (.xlsx)"),
        "formatPdf": MessageLookupByLibrary.simpleMessage("PDF"),
        "fromToDates": m0,
        "generatedAt": MessageLookupByLibrary.simpleMessage("تاريخ الإصدار"),
        "generatingReport":
            MessageLookupByLibrary.simpleMessage("جاري تجهيز التقرير..."),
        "genericError": MessageLookupByLibrary.simpleMessage("حدث خطأ"),
        "help": MessageLookupByLibrary.simpleMessage("المساعدة"),
        "helpCenter": MessageLookupByLibrary.simpleMessage("مركز المساعدة"),
        "helpHeroSubtitle": MessageLookupByLibrary.simpleMessage(
            "إرشادات سريعة لاستخدام سجّلها بكفاءة."),
        "helpHowToUse":
            MessageLookupByLibrary.simpleMessage("كيف تستخدم التطبيق؟"),
        "helpStepAddClientDescription": MessageLookupByLibrary.simpleMessage(
            "اضغط زر الإضافة في الأسفل واختر إضافة عميل جديد."),
        "helpStepAddClientTitle":
            MessageLookupByLibrary.simpleMessage("أضف عميلًا"),
        "helpStepAddDebtPaymentDescription":
            MessageLookupByLibrary.simpleMessage(
                "اختر العميل ثم أدخل المبلغ والملاحظة إن وجدت."),
        "helpStepAddDebtPaymentTitle":
            MessageLookupByLibrary.simpleMessage("سجّل دينًا أو دفعة"),
        "helpStepReviewStatementDescription":
            MessageLookupByLibrary.simpleMessage(
                "افتح تفاصيل العميل لمتابعة الديون والدفعات."),
        "helpStepReviewStatementTitle":
            MessageLookupByLibrary.simpleMessage("راجع كشف الحساب"),
        "helpSubtitle": MessageLookupByLibrary.simpleMessage(
            "خطوات الاستخدام والتواصل مع الدعم"),
        "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
        "indebted": MessageLookupByLibrary.simpleMessage("مدين"),
        "indebtedClients": MessageLookupByLibrary.simpleMessage("المدينون"),
        "language": MessageLookupByLibrary.simpleMessage("اللغة"),
        "languageArabic": MessageLookupByLibrary.simpleMessage("العربية"),
        "languageDialogTitle":
            MessageLookupByLibrary.simpleMessage("تغيير اللغة"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("الإنجليزية"),
        "languageSubtitle":
            MessageLookupByLibrary.simpleMessage("اختر لغة التطبيق"),
        "languageSystem": MessageLookupByLibrary.simpleMessage("لغة الجهاز"),
        "lastActivity": MessageLookupByLibrary.simpleMessage("آخر حركة"),
        "lastTransactionColumn":
            MessageLookupByLibrary.simpleMessage("آخر حركة"),
        "late": MessageLookupByLibrary.simpleMessage("متأخر"),
        "lightModeEnabled":
            MessageLookupByLibrary.simpleMessage("الوضع الفاتح مفعل"),
        "localStorage": MessageLookupByLibrary.simpleMessage("التخزين المحلي"),
        "localStorageBody": MessageLookupByLibrary.simpleMessage(
            "يتم حفظ البيانات في قاعدة بيانات محلية داخل الجهاز ولا يحتاج التطبيق إلى خادم لعرضها أو تعديلها."),
        "maybeLater": MessageLookupByLibrary.simpleMessage("لاحقاً"),
        "netBalanceLabel":
            MessageLookupByLibrary.simpleMessage("المتبقي عليه (دين)"),
        "netPeriodMovementLabel":
            MessageLookupByLibrary.simpleMessage("صافي حركة الفترة"),
        "netReceivablesLabel":
            MessageLookupByLibrary.simpleMessage("إجمالي الديون المتبقية"),
        "noActivityYet": MessageLookupByLibrary.simpleMessage("لا يوجد بعد"),
        "noClientTransactions":
            MessageLookupByLibrary.simpleMessage("لا يوجد ديون او دفعات مسجلة"),
        "noClientWithName":
            MessageLookupByLibrary.simpleMessage("لا يوجد عميل بهذا الاسم"),
        "noClients": MessageLookupByLibrary.simpleMessage("لا يوجد عملاء"),
        "noLogin": MessageLookupByLibrary.simpleMessage("لا يوجد تسجيل دخول"),
        "noLoginBody": MessageLookupByLibrary.simpleMessage(
            "لا يتم استخدام حسابات أو رموز وصول أو جلسات مصادقة في مسار التشغيل الحالي."),
        "noNotifications":
            MessageLookupByLibrary.simpleMessage("لا توجد إشعارات"),
        "noNotificationsSubtitle": MessageLookupByLibrary.simpleMessage(
            "ستظهر هنا التنبيهات عند وجود ديون متأخرة أو تذكيرات بالنسخ الاحتياطي."),
        "noRegisteredDebts":
            MessageLookupByLibrary.simpleMessage("لا يوجد ديون مسجلة"),
        "noRegisteredPayments":
            MessageLookupByLibrary.simpleMessage("لا يوجد دفعات مسجلة"),
        "noTransactions":
            MessageLookupByLibrary.simpleMessage("لا يوجد تحويلات"),
        "noTransactionsInRange": MessageLookupByLibrary.simpleMessage(
            "لا توجد حركات مالية في الفترة المحددة"),
        "nonIndebtedClients":
            MessageLookupByLibrary.simpleMessage("غير المدينون"),
        "notIndebted": MessageLookupByLibrary.simpleMessage("غير مدين"),
        "note": MessageLookupByLibrary.simpleMessage("ملاحظة"),
        "noteColumn": MessageLookupByLibrary.simpleMessage("الوصف / الملاحظة"),
        "notifications": MessageLookupByLibrary.simpleMessage("الإشعارات"),
        "notificationsSubtitle": MessageLookupByLibrary.simpleMessage(
            "تنبيهات الديون المتأخرة والنسخ الاحتياطي"),
        "openFile": MessageLookupByLibrary.simpleMessage("فتح الملف"),
        "optional": MessageLookupByLibrary.simpleMessage("( اختياري )"),
        "optionalNote":
            MessageLookupByLibrary.simpleMessage("ملاحظة (اختياري)"),
        "ourMission": MessageLookupByLibrary.simpleMessage("رسالتنا"),
        "overdueDebtsSection":
            MessageLookupByLibrary.simpleMessage("ديون متأخرة"),
        "pageOfPages": m1,
        "pay": MessageLookupByLibrary.simpleMessage("تسديد"),
        "paymentAddedSuccessfully":
            MessageLookupByLibrary.simpleMessage("تم اضافة الدفعة بنجاح"),
        "paymentReminderFailed": MessageLookupByLibrary.simpleMessage(
            "تعذر إرسال التذكير في الوقت الحالي."),
        "paymentReminderMessage": m2,
        "payments": MessageLookupByLibrary.simpleMessage("دفعات"),
        "periodDebtsLabel": MessageLookupByLibrary.simpleMessage("ديون الفترة"),
        "periodLabel": MessageLookupByLibrary.simpleMessage("الفترة"),
        "periodPaymentsLabel":
            MessageLookupByLibrary.simpleMessage("دفعات الفترة"),
        "phoneColumn": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الموبايل"),
        "privacyIntro": MessageLookupByLibrary.simpleMessage(
            "سجّلها يعمل محليًا حاليًا، لذلك تبقى بيانات العملاء والديون والدفعات على جهازك."),
        "privacyPolicy": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
        "privacyPolicySubtitle": MessageLookupByLibrary.simpleMessage(
            "كيف يحافظ التطبيق على بياناتك محليًا"),
        "rangeAllTime": MessageLookupByLibrary.simpleMessage("كل الفترات"),
        "rangeCustom": MessageLookupByLibrary.simpleMessage("فترة مخصصة"),
        "rangeLast30Days": MessageLookupByLibrary.simpleMessage("آخر 30 يوماً"),
        "rangeThisMonth": MessageLookupByLibrary.simpleMessage("هذا الشهر"),
        "rateAppSubtitle": MessageLookupByLibrary.simpleMessage(
            "تقييمك يساعدنا على تحسين التطبيق ووصوله للجميع"),
        "rateAppTitle":
            MessageLookupByLibrary.simpleMessage("قيّم تطبيق سجّلها"),
        "recentDebts": MessageLookupByLibrary.simpleMessage("اخر الديون"),
        "recentPayments": MessageLookupByLibrary.simpleMessage("اخر الدفعات"),
        "reportFailed": MessageLookupByLibrary.simpleMessage(
            "تعذر إنشاء التقرير أو مشاركته"),
        "reportFormat": MessageLookupByLibrary.simpleMessage("صيغة التقرير"),
        "reportSaveCanceled":
            MessageLookupByLibrary.simpleMessage("تم إلغاء حفظ التقرير"),
        "reportSavedSuccessfully":
            MessageLookupByLibrary.simpleMessage("تم حفظ التقرير بنجاح"),
        "retry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
        "runningBalanceColumn":
            MessageLookupByLibrary.simpleMessage("الرصيد التراكمي"),
        "save": MessageLookupByLibrary.simpleMessage("حفظ"),
        "saveFile": MessageLookupByLibrary.simpleMessage("حفظ الملف"),
        "searchByName": MessageLookupByLibrary.simpleMessage("ابحث بالاسم …"),
        "searchClientNameHint":
            MessageLookupByLibrary.simpleMessage("ابحث عن اسم العميل"),
        "searchClientsHint": MessageLookupByLibrary.simpleMessage(
            "البحث بالاسم أو رقم الهاتف..."),
        "searchGenericError": MessageLookupByLibrary.simpleMessage(
            "حدث خطأ ما، يرجى المحاولة مرة أخرى"),
        "sendPaymentReminder":
            MessageLookupByLibrary.simpleMessage("إرسال تذكير بالدفع"),
        "sendSummaryWhatsapp":
            MessageLookupByLibrary.simpleMessage("إرسال ملخص عبر واتساب"),
        "settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
        "settingsAppSection": MessageLookupByLibrary.simpleMessage("التطبيق"),
        "settingsHelpSection":
            MessageLookupByLibrary.simpleMessage("المساعدة والمعلومات"),
        "settled": MessageLookupByLibrary.simpleMessage("مسدّد"),
        "settledClientsLabel":
            MessageLookupByLibrary.simpleMessage("العملاء المسددون"),
        "shareFile": MessageLookupByLibrary.simpleMessage("مشاركة الملف"),
        "shopSummaryReport":
            MessageLookupByLibrary.simpleMessage("تقرير شامل للديون"),
        "shopSummarySubtitle": MessageLookupByLibrary.simpleMessage(
            "تصدير ملخص جميع العملاء والأرصدة (PDF / Excel)"),
        "startSearchTyping":
            MessageLookupByLibrary.simpleMessage("اكتب للبدء بالبحث…"),
        "statementFilePrefix": MessageLookupByLibrary.simpleMessage("كشف_حساب"),
        "statusColumn": MessageLookupByLibrary.simpleMessage("الحالة"),
        "summaryFilePrefix":
            MessageLookupByLibrary.simpleMessage("تقرير_الديون"),
        "supportDevSubtitle": MessageLookupByLibrary.simpleMessage(
            "مساهمة اختيارية تساعد على استمرار تطوير سجّلها"),
        "supportDevTitle":
            MessageLookupByLibrary.simpleMessage("ادعم تطوير التطبيق"),
        "supportPromptAction":
            MessageLookupByLibrary.simpleMessage("ادعم تطوير التطبيق"),
        "supportPromptBody": MessageLookupByLibrary.simpleMessage(
            "سجّلها وفّر عليك وقتك؟ دعمك البسيط يساعدنا نطوّر التطبيق باستمرار"),
        "supportPromptTitle":
            MessageLookupByLibrary.simpleMessage("سجّلها وفّر عليك وقتك؟"),
        "supportSectionTitle":
            MessageLookupByLibrary.simpleMessage("دعم التطبيق"),
        "supportThankYou": MessageLookupByLibrary.simpleMessage(
            "شكراً لدعمك المستمر لتطبيق سجّلها!"),
        "technicalSupport": MessageLookupByLibrary.simpleMessage("الدعم الفني"),
        "technicalSupportDescription": MessageLookupByLibrary.simpleMessage(
            "لأي استفسار أو اقتراح، يمكنك التواصل معنا عبر واتساب."),
        "termsAndConditions":
            MessageLookupByLibrary.simpleMessage("الشروط والأحكام"),
        "termsAndConditionsSubtitle":
            MessageLookupByLibrary.simpleMessage("قواعد الاستخدام والمسؤولية"),
        "termsDataAccuracy":
            MessageLookupByLibrary.simpleMessage("دقة البيانات"),
        "termsDataAccuracyBody": MessageLookupByLibrary.simpleMessage(
            "المستخدم مسؤول عن إدخال البيانات ومراجعتها والتأكد من صحة المبالغ والتواريخ."),
        "termsIntro": MessageLookupByLibrary.simpleMessage(
            "باستخدام سجّلها، أنت توافق على استخدامه كأداة تنظيم محلية لإدارة سجلاتك."),
        "termsLocalData":
            MessageLookupByLibrary.simpleMessage("البيانات المحلية"),
        "termsLocalDataBody": MessageLookupByLibrary.simpleMessage(
            "بما أن التطبيق يعمل دون خادم، فإن الحفاظ على الجهاز ونسخ البيانات احتياطيًا مسؤولية المستخدم."),
        "termsPersonalUse":
            MessageLookupByLibrary.simpleMessage("الاستخدام الشخصي"),
        "termsPersonalUseBody": MessageLookupByLibrary.simpleMessage(
            "التطبيق مخصص لتسجيل ومتابعة الديون والدفعات بطريقة تنظيمية ولا يعد بديلًا عن الاستشارة القانونية أو المحاسبية."),
        "total": MessageLookupByLibrary.simpleMessage("إجمالي"),
        "totalDebts": MessageLookupByLibrary.simpleMessage("إجمالي الديون"),
        "totalDebtsLabel":
            MessageLookupByLibrary.simpleMessage("إجمالي الديون"),
        "totalPaymentsLabel":
            MessageLookupByLibrary.simpleMessage("إجمالي الدفعات"),
        "transactions": MessageLookupByLibrary.simpleMessage("التحويلات"),
        "typeColumn": MessageLookupByLibrary.simpleMessage("النوع"),
        "unknown": MessageLookupByLibrary.simpleMessage("غير معروف"),
        "updateClientFailed":
            MessageLookupByLibrary.simpleMessage("فشل تحديث بيانات العميل"),
        "versionLabel":
            MessageLookupByLibrary.simpleMessage("سجّلها الإصدار 3.0.0"),
        "versionShort": MessageLookupByLibrary.simpleMessage("الإصدار"),
        "whatMakesAppDifferent":
            MessageLookupByLibrary.simpleMessage("ما يميز التطبيق"),
        "whatsapp": MessageLookupByLibrary.simpleMessage("واتساب"),
        "whatsappAttachHint": MessageLookupByLibrary.simpleMessage(
            "لإرسال ملف PDF أو Excel كمرفق، استخدم زر «مشاركة الملف» أعلاه."),
        "whatsappStatementSummary": m3
      };
}
