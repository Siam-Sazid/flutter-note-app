import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/entities/user_entity.dart';
import 'supabase_provider.dart';
import 'usecase_providers.dart';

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
    state = await AsyncValue.guard(() => _ref.read(signInUseCaseProvider).call(email, password));
  }

  Future<void> signUp(String email, String password, String name) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _ref.read(signUpUseCaseProvider).call(email, password, name));
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _ref.read(signOutUseCaseProvider).call());
  }
}

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<void>>((ref) {
  return AuthController(ref);
});
