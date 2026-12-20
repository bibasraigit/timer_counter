import 'dart:io';

class AdHelper {
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-9970694124684445/6381713421';
    } else {
      throw UnsupportedError('Unsupported Platform Error');
    }
  }
}
