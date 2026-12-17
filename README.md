<div align="center">

# سجّلها — Sajilha | Electronic Debt Ledger

**A fast, offline-first Flutter mobile application designed for retail shop owners and small businesses to track customer debts, payments, and account statements effortlessly.**

[![Google Play](https://img.shields.io/badge/Google_Play-Download-0B5D47?style=for-the-badge&logo=google-play&logoColor=white)](https://play.google.com/store/apps/details?id=com.molhamsheikh.sajilha)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-Android-149C77?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com)

</div>

---

## Overview

**Sajilha (سجّلها)** replaces fragile paper notebooks with a clean, reliable digital debt ledger built specifically for everyday shop workflows. It lets store owners record customer debts and partial/full payments in seconds, export branded PDF and Excel account statements, schedule payment reminders, and keep financial data backed up and password-protected — all working seamlessly offline.

---

## Key Features

### Customer & Debt Management

- **Fast Ledger Recording:** Add debts and payments with timestamps, notes, and automatic real-time running balances.
- **Smart Contact Integration:** Optional phone number support with native device contact picker and automatic phone number normalization.
- **Shop-Wide Financial Overview:** Instant totals for outstanding receivables, collected payments, and customer settlement status.

### Professional Reports (PDF & Excel)

- **Customer Account Statements:** Export detailed, chronological customer statements with date range filters (All Time, This Month, Last 30 Days, Custom Range).
- **All-Customers Summary Report:** Generate a full shop ledger summary in one tap.
- **Dual Format Export:** Supports styled **PDF (`.pdf`)** with full Arabic RTL font shaping and structured **Excel (`.xlsx`)** spreadsheets with numeric values ready for formulas.
- **Flexible Sharing:** Share files via the native OS Share Sheet (WhatsApp, Telegram, Email) or save/open locally, with an optional quick WhatsApp summary action when a customer's phone number is available.

### Security, Backup & Reminders

- **App Lock Protection:** Password protection to keep sensitive business and customer records private.
- **Local Backup & Reminders:** Backup and restore ledger data locally with scheduled backup reminders.
- **Scheduled Local Notifications:** Debt due-date and follow-up reminders powered by `flutter_local_notifications` with device-boot persistence.

### Localization, Currencies & UX

- **Bilingual & RTL/LTR Ready:** Full localization support (Arabic RTL & English LTR) across both the UI and exported reports.
- **Dynamic Currency Support:** Adapts automatically to the configured app currency settings without hardcoded symbols.
- **Modern Branded Theme:** Polished Light and Dark modes built around the Sajilha visual identity (`#0B5D47` Emerald, `#149C77` Mint, `#D4AF37` Royal Gold).

### Monetization & Engagement

- **Non-Intrusive Ads:** Anchored adaptive banners via Google AdMob (`google_mobile_ads`) with automatic debug/release separation.
- **Smart Rating & Developer Support:** Milestone-based Google Play In-App Review prompts (`in_app_review`) and Google Play Billing support (`in_app_purchase`) separated cleanly to avoid interrupting shop workflows.

---

## Screenshots

<!-- Replace the paths below with your actual app screenshots stored in a `docs/screenshots/` folder -->

|          Home & Overview           |            Customer Ledger             |      Account Statement (PDF/Excel)       |            Settings & Security             |
| :--------------------------------: | :------------------------------------: | :--------------------------------------: | :----------------------------------------: |
| ![Home](docs/screenshots/home.png) | ![Ledger](docs/screenshots/ledger.png) | ![Reports](docs/screenshots/reports.png) | ![Settings](docs/screenshots/settings.png) |

---

## Tech Stack & Architecture

- **Framework:** Flutter & Dart
- **State Management:** BLoC / Cubit
- **Architecture:** Modular feature-first & clean separation of concerns (thin views, single-responsibility widgets, dedicated core services)
- **Key Packages & Integrations:**
  - `flutter_bloc` — Predictable state management
  - `shared_preferences` — Settings & engagement state persistence
  - `flutter_local_notifications` — Scheduled debt & backup reminders
  - `google_mobile_ads` — Adaptive banner ad integration
  - `in_app_review` & `in_app_purchase` — Play Store review & billing flows
  - PDF & Excel export libraries + `share_plus` — Report generation and native file sharing

### Project Structure

```text
lib/
├── core/
│   ├── ads/           # Ad unit configuration & debug/release resolution
│   ├── cubits/        # App-wide Cubits (theme, locale, currency, etc.)
│   ├── entities/      # Core domain entities
│   ├── errors/        # Failure & exception handling
│   ├── functions/     # Reusable utilities & formatters
│   ├── models/        # Data models & serialization
│   ├── routing/       # App navigation & route definitions
│   └── services/      # Ads, device contacts, rating, notifications, export
└── features/          # Feature modules (screens, widgets, controllers)
```
