// TODO: Implement platform_auth
abstract class PlatformAuth {
  Future<bool> authenticate(String reason);
}

class NoAuth implements PlatformAuth {
  @override
  Future<bool> authenticate(String reason) async => true;
}
