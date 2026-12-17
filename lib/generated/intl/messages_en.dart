// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(from, to) => "From ${from} to ${to}";

  static String m1(current, total) => "Page ${current} of ${total}";

  static String m2(name, appName, amount) =>
      "Hello ${name},\nThis is a friendly reminder from ${appName} that your remaining debt balance is ${amount}.\nThank you for your cooperation.";

  static String m3(name, debts, payments, balance) =>
      "Hello ${name},\nHere is your account summary from Sajilha:\n• Total debts: ${debts}\n• Total payments: ${payments}\n• Net balance: ${balance}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "Sign_in": MessageLookupByLibrary.simpleMessage("Sign In"),
        "aboutUs": MessageLookupByLibrary.simpleMessage("About us"),
        "aboutUsSubtitle": MessageLookupByLibrary.simpleMessage(
            "The app idea, mission, and contact details"),
        "accountStatement": MessageLookupByLibrary.simpleMessage("Statement"),
        "addClientFailed":
            MessageLookupByLibrary.simpleMessage("Failed to add client"),
        "addClientSubtitle": MessageLookupByLibrary.simpleMessage(
            "Register a client to track debts"),
        "addDebtFailed":
            MessageLookupByLibrary.simpleMessage("Failed to add debt"),
        "addDebtSubtitle": MessageLookupByLibrary.simpleMessage(
            "Register a new debt for a client"),
        "addNewClient": MessageLookupByLibrary.simpleMessage("Add new client"),
        "addNewDebt": MessageLookupByLibrary.simpleMessage("Add new debt"),
        "addNewPayment":
            MessageLookupByLibrary.simpleMessage("Add new payment"),
        "addPaymentFailed":
            MessageLookupByLibrary.simpleMessage("Failed to add payment"),
        "addPaymentSubtitle": MessageLookupByLibrary.simpleMessage(
            "Register a new payment for a client"),
        "address": MessageLookupByLibrary.simpleMessage("Address"),
        "addressColumn": MessageLookupByLibrary.simpleMessage("Address"),
        "all": MessageLookupByLibrary.simpleMessage("All"),
        "amount": MessageLookupByLibrary.simpleMessage("Amount"),
        "amountColumn": MessageLookupByLibrary.simpleMessage("Amount"),
        "appName": MessageLookupByLibrary.simpleMessage("Sajilha"),
        "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
        "backupRemindersSection":
            MessageLookupByLibrary.simpleMessage("Backup reminders"),
        "backupResponsibility":
            MessageLookupByLibrary.simpleMessage("Backup responsibility"),
        "backupResponsibilityBody": MessageLookupByLibrary.simpleMessage(
            "Deleting the app or its data from system settings may delete local records."),
        "balance": MessageLookupByLibrary.simpleMessage("Balance"),
        "balanceColumn": MessageLookupByLibrary.simpleMessage("Balance"),
        "brandMission": MessageLookupByLibrary.simpleMessage(
            "We help individuals and small businesses record debts and payments quickly, and track balances clearly without complexity."),
        "brandTagline": MessageLookupByLibrary.simpleMessage(
            "Manage debts and payments simply"),
        "brandValueArabicUi":
            MessageLookupByLibrary.simpleMessage("Simple Arabic interface"),
        "brandValueClearNumbers": MessageLookupByLibrary.simpleMessage(
            "Clear numbers that are easy to review"),
        "brandValueOffline":
            MessageLookupByLibrary.simpleMessage("Local offline work"),
        "brandValuePrivacy":
            MessageLookupByLibrary.simpleMessage("Privacy first"),
        "call": MessageLookupByLibrary.simpleMessage("Call"),
        "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "chooseClientValidation": MessageLookupByLibrary.simpleMessage(
            "Please choose a client from the list"),
        "clear": MessageLookupByLibrary.simpleMessage("Clear"),
        "clearField": MessageLookupByLibrary.simpleMessage("Clear"),
        "client": MessageLookupByLibrary.simpleMessage("Client"),
        "clientAccountStatement":
            MessageLookupByLibrary.simpleMessage("Customer account statement"),
        "clientAddedSuccessfully":
            MessageLookupByLibrary.simpleMessage("Client added successfully"),
        "clientAlreadySettled": MessageLookupByLibrary.simpleMessage(
            "This customer has already settled their debt."),
        "clientDeletedSuccessfully":
            MessageLookupByLibrary.simpleMessage("Client deleted successfully"),
        "clientName": MessageLookupByLibrary.simpleMessage("Client name"),
        "clientNameColumn": MessageLookupByLibrary.simpleMessage("Client name"),
        "clientSearchError": MessageLookupByLibrary.simpleMessage(
            "An error occurred while searching"),
        "clientUnit": MessageLookupByLibrary.simpleMessage("client"),
        "clientUpdatedSuccessfully":
            MessageLookupByLibrary.simpleMessage("Client updated successfully"),
        "clients": MessageLookupByLibrary.simpleMessage("Clients"),
        "confirmDelete": MessageLookupByLibrary.simpleMessage("Confirm delete"),
        "contactUs": MessageLookupByLibrary.simpleMessage("Contact us"),
        "contactUsWhatsapp":
            MessageLookupByLibrary.simpleMessage("Contact us on WhatsApp"),
        "creditBalance": MessageLookupByLibrary.simpleMessage("Credit"),
        "currencyColumn": MessageLookupByLibrary.simpleMessage("Currency"),
        "currencySyp": MessageLookupByLibrary.simpleMessage("SYP"),
        "currentDebtColumn":
            MessageLookupByLibrary.simpleMessage("Remaining Debt"),
        "darkModeEnabled":
            MessageLookupByLibrary.simpleMessage("Dark mode enabled"),
        "dateColumn": MessageLookupByLibrary.simpleMessage("Date"),
        "dateRange": MessageLookupByLibrary.simpleMessage("Date range"),
        "debt": MessageLookupByLibrary.simpleMessage("Debt"),
        "debtSavedSuccessfully":
            MessageLookupByLibrary.simpleMessage("Debt saved successfully"),
        "debts": MessageLookupByLibrary.simpleMessage("Debts"),
        "delete": MessageLookupByLibrary.simpleMessage("Delete"),
        "deleteClientQuestion": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to delete this client?"),
        "edit": MessageLookupByLibrary.simpleMessage("Edit"),
        "editClientInfo":
            MessageLookupByLibrary.simpleMessage("Edit client info"),
        "emptyHomeSubtitle": MessageLookupByLibrary.simpleMessage(
            "Start by adding your first client or debt using the (+) button below."),
        "emptyHomeTitle":
            MessageLookupByLibrary.simpleMessage("Welcome to Sajilha"),
        "exportReport": MessageLookupByLibrary.simpleMessage("Export report"),
        "exportStatement":
            MessageLookupByLibrary.simpleMessage("Export statement"),
        "formatExcel": MessageLookupByLibrary.simpleMessage("Excel (.xlsx)"),
        "formatPdf": MessageLookupByLibrary.simpleMessage("PDF"),
        "fromToDates": m0,
        "generatedAt": MessageLookupByLibrary.simpleMessage("Generated at"),
        "generatingReport":
            MessageLookupByLibrary.simpleMessage("Generating report..."),
        "genericError":
            MessageLookupByLibrary.simpleMessage("An error occurred"),
        "help": MessageLookupByLibrary.simpleMessage("Help"),
        "helpCenter": MessageLookupByLibrary.simpleMessage("Help center"),
        "helpHeroSubtitle": MessageLookupByLibrary.simpleMessage(
            "Quick guidance for using Sajilha efficiently."),
        "helpHowToUse":
            MessageLookupByLibrary.simpleMessage("How to use the app?"),
        "helpStepAddClientDescription": MessageLookupByLibrary.simpleMessage(
            "Tap the add button at the bottom and choose Add new client."),
        "helpStepAddClientTitle":
            MessageLookupByLibrary.simpleMessage("Add a client"),
        "helpStepAddDebtPaymentDescription":
            MessageLookupByLibrary.simpleMessage(
                "Choose the client, then enter the amount and note if needed."),
        "helpStepAddDebtPaymentTitle":
            MessageLookupByLibrary.simpleMessage("Register a debt or payment"),
        "helpStepReviewStatementDescription":
            MessageLookupByLibrary.simpleMessage(
                "Open client details to track debts and payments."),
        "helpStepReviewStatementTitle":
            MessageLookupByLibrary.simpleMessage("Review the statement"),
        "helpSubtitle": MessageLookupByLibrary.simpleMessage(
            "Usage steps and support contact"),
        "home": MessageLookupByLibrary.simpleMessage("Home"),
        "indebted": MessageLookupByLibrary.simpleMessage("Indebted"),
        "indebtedClients": MessageLookupByLibrary.simpleMessage("Indebted"),
        "language": MessageLookupByLibrary.simpleMessage("Language"),
        "languageArabic": MessageLookupByLibrary.simpleMessage("Arabic"),
        "languageDialogTitle":
            MessageLookupByLibrary.simpleMessage("Change language"),
        "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "languageSubtitle":
            MessageLookupByLibrary.simpleMessage("Choose the app language"),
        "languageSystem": MessageLookupByLibrary.simpleMessage("System"),
        "lastActivity": MessageLookupByLibrary.simpleMessage("Last activity"),
        "lastTransactionColumn":
            MessageLookupByLibrary.simpleMessage("Last transaction"),
        "late": MessageLookupByLibrary.simpleMessage("Late"),
        "lightModeEnabled":
            MessageLookupByLibrary.simpleMessage("Light mode enabled"),
        "localStorage": MessageLookupByLibrary.simpleMessage("Local storage"),
        "localStorageBody": MessageLookupByLibrary.simpleMessage(
            "Data is saved in a local database on the device and the app does not need a server to show or edit it."),
        "maybeLater": MessageLookupByLibrary.simpleMessage("Maybe later"),
        "netBalanceLabel":
            MessageLookupByLibrary.simpleMessage("Remaining Debt"),
        "netPeriodMovementLabel":
            MessageLookupByLibrary.simpleMessage("Net Period Movement"),
        "netReceivablesLabel":
            MessageLookupByLibrary.simpleMessage("Total Remaining Debt"),
        "noActivityYet":
            MessageLookupByLibrary.simpleMessage("No activity yet"),
        "noClientTransactions": MessageLookupByLibrary.simpleMessage(
            "No debts or payments registered"),
        "noClientWithName": MessageLookupByLibrary.simpleMessage(
            "No client found with this name"),
        "noClients": MessageLookupByLibrary.simpleMessage("No clients"),
        "noLogin": MessageLookupByLibrary.simpleMessage("No login"),
        "noLoginBody": MessageLookupByLibrary.simpleMessage(
            "Accounts, access tokens, and authentication sessions are not used in the current local flow."),
        "noNotifications":
            MessageLookupByLibrary.simpleMessage("No notifications"),
        "noNotificationsSubtitle": MessageLookupByLibrary.simpleMessage(
            "Alerts will appear here when there are overdue debts or backup reminders."),
        "noRegisteredDebts":
            MessageLookupByLibrary.simpleMessage("No registered debts"),
        "noRegisteredPayments":
            MessageLookupByLibrary.simpleMessage("No registered payments"),
        "noTransactions":
            MessageLookupByLibrary.simpleMessage("No transactions"),
        "noTransactionsInRange": MessageLookupByLibrary.simpleMessage(
            "No transactions in the selected period"),
        "nonIndebtedClients": MessageLookupByLibrary.simpleMessage("Clear"),
        "notIndebted": MessageLookupByLibrary.simpleMessage("Not indebted"),
        "note": MessageLookupByLibrary.simpleMessage("Note"),
        "noteColumn":
            MessageLookupByLibrary.simpleMessage("Description / Note"),
        "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
        "notificationsSubtitle": MessageLookupByLibrary.simpleMessage(
            "Overdue debt alerts and backup reminders"),
        "openFile": MessageLookupByLibrary.simpleMessage("Open file"),
        "optional": MessageLookupByLibrary.simpleMessage("(optional)"),
        "optionalNote": MessageLookupByLibrary.simpleMessage("Note (optional)"),
        "ourMission": MessageLookupByLibrary.simpleMessage("Our mission"),
        "overdueDebtsSection":
            MessageLookupByLibrary.simpleMessage("Overdue debts"),
        "pageOfPages": m1,
        "pay": MessageLookupByLibrary.simpleMessage("Pay"),
        "paymentAddedSuccessfully":
            MessageLookupByLibrary.simpleMessage("Payment added successfully"),
        "paymentReminderFailed": MessageLookupByLibrary.simpleMessage(
            "Unable to send the reminder right now."),
        "paymentReminderMessage": m2,
        "payments": MessageLookupByLibrary.simpleMessage("Payments"),
        "periodDebtsLabel":
            MessageLookupByLibrary.simpleMessage("Period Debts"),
        "periodLabel": MessageLookupByLibrary.simpleMessage("Period"),
        "periodPaymentsLabel":
            MessageLookupByLibrary.simpleMessage("Period Payments"),
        "phoneColumn": MessageLookupByLibrary.simpleMessage("Phone"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("Mobile number"),
        "privacyIntro": MessageLookupByLibrary.simpleMessage(
            "Sajilha currently works locally, so client, debt, and payment data stays on your device."),
        "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy policy"),
        "privacyPolicySubtitle": MessageLookupByLibrary.simpleMessage(
            "How the app keeps your data local"),
        "rangeAllTime": MessageLookupByLibrary.simpleMessage("All time"),
        "rangeCustom": MessageLookupByLibrary.simpleMessage("Custom range"),
        "rangeLast30Days": MessageLookupByLibrary.simpleMessage("Last 30 days"),
        "rangeThisMonth": MessageLookupByLibrary.simpleMessage("This month"),
        "rateAppSubtitle": MessageLookupByLibrary.simpleMessage(
            "Your rating helps us grow and improve Sajilha"),
        "rateAppTitle": MessageLookupByLibrary.simpleMessage("Rate Sajilha"),
        "recentDebts": MessageLookupByLibrary.simpleMessage("Recent debts"),
        "recentPayments":
            MessageLookupByLibrary.simpleMessage("Recent payments"),
        "reportFailed": MessageLookupByLibrary.simpleMessage(
            "Failed to generate or share report"),
        "reportFormat": MessageLookupByLibrary.simpleMessage("Report format"),
        "reportSaveCanceled":
            MessageLookupByLibrary.simpleMessage("Report save canceled"),
        "reportSavedSuccessfully":
            MessageLookupByLibrary.simpleMessage("Report saved successfully"),
        "retry": MessageLookupByLibrary.simpleMessage("Retry"),
        "runningBalanceColumn":
            MessageLookupByLibrary.simpleMessage("Running balance"),
        "save": MessageLookupByLibrary.simpleMessage("Save"),
        "saveFile": MessageLookupByLibrary.simpleMessage("Save file"),
        "searchByName":
            MessageLookupByLibrary.simpleMessage("Search by name …"),
        "searchClientNameHint":
            MessageLookupByLibrary.simpleMessage("Search client name"),
        "searchClientsHint": MessageLookupByLibrary.simpleMessage(
            "Search by name or phone number..."),
        "searchGenericError": MessageLookupByLibrary.simpleMessage(
            "Something went wrong, please try again"),
        "sendPaymentReminder":
            MessageLookupByLibrary.simpleMessage("Send Payment Reminder"),
        "sendSummaryWhatsapp":
            MessageLookupByLibrary.simpleMessage("Send summary via WhatsApp"),
        "settings": MessageLookupByLibrary.simpleMessage("Settings"),
        "settingsAppSection": MessageLookupByLibrary.simpleMessage("App"),
        "settingsHelpSection":
            MessageLookupByLibrary.simpleMessage("Help and information"),
        "settled": MessageLookupByLibrary.simpleMessage("Settled"),
        "settledClientsLabel":
            MessageLookupByLibrary.simpleMessage("Settled clients"),
        "shareFile": MessageLookupByLibrary.simpleMessage("Share file"),
        "shopSummaryReport":
            MessageLookupByLibrary.simpleMessage("All customers debt summary"),
        "shopSummarySubtitle": MessageLookupByLibrary.simpleMessage(
            "Export all customers & balances summary (PDF / Excel)"),
        "startSearchTyping":
            MessageLookupByLibrary.simpleMessage("Type to start searching…"),
        "statementFilePrefix":
            MessageLookupByLibrary.simpleMessage("statement"),
        "statusColumn": MessageLookupByLibrary.simpleMessage("Status"),
        "summaryFilePrefix":
            MessageLookupByLibrary.simpleMessage("debts_summary"),
        "supportDevSubtitle": MessageLookupByLibrary.simpleMessage(
            "Optional contribution to support ongoing app updates"),
        "supportDevTitle":
            MessageLookupByLibrary.simpleMessage("Support App Development"),
        "supportPromptAction":
            MessageLookupByLibrary.simpleMessage("Support App Development"),
        "supportPromptBody": MessageLookupByLibrary.simpleMessage(
            "Has Sajilha saved you time? Your small support helps us continuously improve the app"),
        "supportPromptTitle":
            MessageLookupByLibrary.simpleMessage("Has Sajilha saved you time?"),
        "supportSectionTitle":
            MessageLookupByLibrary.simpleMessage("Support the App"),
        "supportThankYou": MessageLookupByLibrary.simpleMessage(
            "Thank you for supporting Sajilha!"),
        "technicalSupport":
            MessageLookupByLibrary.simpleMessage("Technical support"),
        "technicalSupportDescription": MessageLookupByLibrary.simpleMessage(
            "For any question or suggestion, contact us on WhatsApp."),
        "termsAndConditions":
            MessageLookupByLibrary.simpleMessage("Terms and conditions"),
        "termsAndConditionsSubtitle": MessageLookupByLibrary.simpleMessage(
            "Usage rules and responsibility"),
        "termsDataAccuracy":
            MessageLookupByLibrary.simpleMessage("Data accuracy"),
        "termsDataAccuracyBody": MessageLookupByLibrary.simpleMessage(
            "The user is responsible for entering and reviewing data and checking amounts and dates."),
        "termsIntro": MessageLookupByLibrary.simpleMessage(
            "By using Sajilha, you agree to use it as a local organization tool for your records."),
        "termsLocalData": MessageLookupByLibrary.simpleMessage("Local data"),
        "termsLocalDataBody": MessageLookupByLibrary.simpleMessage(
            "Because the app works without a server, protecting the device and backing up data is the user\'s responsibility."),
        "termsPersonalUse":
            MessageLookupByLibrary.simpleMessage("Personal use"),
        "termsPersonalUseBody": MessageLookupByLibrary.simpleMessage(
            "The app is for recording and tracking debts and payments for organization only and is not a substitute for legal or accounting advice."),
        "total": MessageLookupByLibrary.simpleMessage("Total"),
        "totalDebts": MessageLookupByLibrary.simpleMessage("Total debts"),
        "totalDebtsLabel": MessageLookupByLibrary.simpleMessage("Total Debts"),
        "totalPaymentsLabel":
            MessageLookupByLibrary.simpleMessage("Total Payments"),
        "transactions": MessageLookupByLibrary.simpleMessage("Transactions"),
        "typeColumn": MessageLookupByLibrary.simpleMessage("Type"),
        "unknown": MessageLookupByLibrary.simpleMessage("Unknown"),
        "updateClientFailed":
            MessageLookupByLibrary.simpleMessage("Failed to update client"),
        "versionLabel":
            MessageLookupByLibrary.simpleMessage("Sajilha version 3.0.0"),
        "versionShort": MessageLookupByLibrary.simpleMessage("Version"),
        "whatMakesAppDifferent": MessageLookupByLibrary.simpleMessage(
            "What makes the app different"),
        "whatsapp": MessageLookupByLibrary.simpleMessage("WhatsApp"),
        "whatsappAttachHint": MessageLookupByLibrary.simpleMessage(
            "To attach the PDF or Excel file directly, use Share file above."),
        "whatsappStatementSummary": m3
      };
}
