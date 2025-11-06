// 🧱 Singleton Pattern: إعدادات عامة لتطبيق Smart Café

class AppConfig {
  // الخطوة 1: اجعل الـ constructor خاص (private)
  AppConfig._();

  // الخطوة 2: أنشئ نسخة واحدة فقط (Singleton)
  static final AppConfig _instance = AppConfig._();

  // الخطوة 3: استخدم factory لإرجاع نفس النسخة دائمًا
  factory AppConfig() => _instance;

  // إعدادات عامة للتطبيق
  final String apiUrl = 'https://api.smartcafe.app';
  final bool isProduction = true;
  final String appName = 'Smart Café';
}
