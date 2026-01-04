import "package:local_auth/local_auth.dart";

import "service.dart";

class AuthService extends Service {
  final _plugin = LocalAuthentication();

  @override
  Future<void> init() async { }

  Future<bool> auth() => _plugin.authenticate(
    localizedReason: "Authenticate to view your albums",
    sensitiveTransaction: false,
  );
}
