
import 'package:package_info_plus/package_info_plus.dart';

class AppInfoService {
  AppInfoService._();

  static Future<PackageInfo> getAppInfo() {
    return PackageInfo.fromPlatform();
  }
}
