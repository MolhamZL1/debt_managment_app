import 'dart:io';
import 'package:flutter/foundation.dart';

class AdUnitIds {
  AdUnitIds._();

  static String get banner {
    if (kDebugMode) {
      // IDs الاختبار الرسمية من Google
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/9214589741'
          : 'ca-app-pub-3940256099942544/2435281174';
    }
    return Platform.isAndroid
        ? 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY' // بدّلها بالـ ID الحقيقي (Android)
        : 'ca-app-pub-XXXXXXXXXXXXXXXX/ZZZZZZZZZZ'; // بدّلها بالـ ID الحقيقي (iOS)
  }
}
