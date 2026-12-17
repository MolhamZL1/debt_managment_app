/// Central configuration holding AdMob ad unit IDs.
class AdsData {
  const AdsData._();

  /// Production AdMob Banner Ad Unit IDs
  static const String androidBannerId =
      'ca-app-pub-6572415616465856/7090814967';
  static const String iosBannerId = 'ca-app-pub-XXXXXXXXXXXXXXXX/ZZZZZZZZZZ';

  /// Google official test banner IDs for debug & profile builds.
  static const String androidTestBannerId =
      'ca-app-pub-3940256099942544/9214589741';
  static const String iosTestBannerId =
      'ca-app-pub-3940256099942544/2435281174';
}
