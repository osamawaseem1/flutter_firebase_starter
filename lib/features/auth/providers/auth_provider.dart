import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/services/auth_service.dart';

class AuthProvider {
  static final authStateProvider = StreamProvider<User?>(
    (ref) => FirebaseAuth.instance.authStateChanges(),
  );

  static final authServiceProvider = Provider<AuthService>(
    (ref) => AuthService(),
  );

  static User? getUser(WidgetRef ref) {
    return ref.watch(authStateProvider).value;
  }
}
