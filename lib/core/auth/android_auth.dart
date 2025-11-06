// TODO: Implement android_auth
import 'package:flutter/services.dart';
import 'platform_auth.dart';

class AndroidAuth implements PlatformAuth {
  static const _channel = MethodChannel('smart_cafe/auth');

  @override
  Future<bool> authenticate(String reason) async {
    final ok = await _channel.invokeMethod<bool>('authenticate', {
      'reason': reason,
    });
    return ok ?? false;
  }
}
