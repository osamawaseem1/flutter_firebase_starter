import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../shared/services/firestore_service.dart';

class UserProvider {
  static final userDocProvider = FutureProvider.autoDispose<Map<String, dynamic>?>((ref) async {
    final user = ref.watch(AuthProvider.authStateProvider).value;
    if (user == null) return null;
    return FirestoreService().getUser(user.uid);
  });
}
