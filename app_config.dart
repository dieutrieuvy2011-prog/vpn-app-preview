/// Cấu hình dùng chung. THAY các giá trị REPLACE_ME bằng dữ liệu thật.
/// Lưu ý: KHÔNG hard-code private key trong bản production – hãy lấy từ backend
/// sau khi đăng nhập và cất bằng flutter_secure_storage.
class AppConfig {
  AppConfig._();

  static const String interfaceName = 'wg0';

  /// Bundle ID của Network Extension (iOS). Phải khớp target WGExtension trong Xcode.
  static const String iosExtensionBundleId = 'com.example.vpnApp.WGExtension';

  /// Private key của client (base64).
  static const String clientPrivateKey = 'REPLACE_ME_CLIENT_PRIVATE_KEY=';

  static const String ipCheckUrl = 'https://api.ipify.org?format=json';
}
