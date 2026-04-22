import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/entities/user_entity.dart';
import 'supabase_provider.dart';

final authStateProvider = StreamProvider<UserEntity?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

final currentUserProvider = FutureProvider<UserEntity?>((ref) {
  return ref.watch(authRepositoryProvider).getCurrentUser();
});

class AuthController extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  AuthController(this._ref) : super(const AsyncValue.data(null));

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _ref.read(authRepositoryProvider).signIn(email, password));
  }

  Future<void> signUp(String email, String password, String name) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _ref.read(authRepositoryProvider).signUp(email, password, name));
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _ref.read(authRepositoryProvider).signOut());
  }
}

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<void>>((ref) {
  return AuthController(ref);
});
