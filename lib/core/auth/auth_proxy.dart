// TODO: Implement auth_proxy
class AuthService {
  Future<bool> login(String email, String password) async {
    print('🔑 تسجيل الدخول كمستخدم عادي');
    return true;
  }

  Future<void> deleteUser(String id) async {
    print('🗑️ حذف المستخدم $id');
  }
}

class AuthProxy extends AuthService {
  final AuthService real;
  final bool isOnline;
  final bool isAdmin;

  AuthProxy(this.real, {required this.isOnline, required this.isAdmin});

  @override
  Future<bool> login(String email, String password) async {
    if (!isOnline) throw Exception('❌ لا يمكن تسجيل الدخول بدون إنترنت');
    return real.login(email, password);
  }

  @override
  Future<void> deleteUser(String id) async {
    if (!isAdmin) throw Exception('🚫 صلاحيات غير كافية');
    return real.deleteUser(id);
  }
}
