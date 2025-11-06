// TODO: Implement ios_auth
import 'package:flutter/services.dart';
import 'platform_auth.dart';

class IosAuth implements PlatformAuth {
  static const _channel = MethodChannel('smart_cafe/auth_ios');

  @override
  Future<bool> authenticate(String reason) async {
    final ok = await _channel.invokeMethod<bool>('authenticate', {
      'reason': reason,
    });
    return ok ?? false;
  }
}
