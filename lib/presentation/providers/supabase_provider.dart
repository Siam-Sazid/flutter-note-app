import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/datasources/supabase_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/note_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/note_repository.dart';

final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

final supabaseRemoteDataSourceProvider = Provider<SupabaseRemoteDataSource>((ref) {
  return SupabaseRemoteDataSource(ref.watch(supabaseClientProvider));
});

final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(supabaseRemoteDataSourceProvider));
});

final noteRepositoryProvider = Provider<INoteRepository>((ref) {
  return NoteRepositoryImpl(ref.watch(supabaseRemoteDataSourceProvider));
});
