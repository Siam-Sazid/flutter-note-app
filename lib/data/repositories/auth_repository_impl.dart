import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/supabase_remote_data_source.dart';

class AuthRepositoryImpl implements IAuthRepository {
  final SupabaseRemoteDataSource _dataSource;

  AuthRepositoryImpl(this._dataSource);

  @override
  Future<UserEntity?> signIn(String email, String password) =>
      _dataSource.signIn(email, password);

  @override
  Future<UserEntity?> signUp(String email, String password, String name) =>
      _dataSource.signUp(email, password, name);

  @override
  Future<void> signOut() => _dataSource.signOut();

  @override
  Future<UserEntity?> getCurrentUser() async => _dataSource.getCurrentUser();

  @override
  Stream<UserEntity?> authStateChanges() => _dataSource.authStateChanges();
}
