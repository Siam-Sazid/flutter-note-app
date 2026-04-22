import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../models/note_model.dart';

class SupabaseRemoteDataSource {
  final SupabaseClient _client;

  SupabaseRemoteDataSource(this._client);

  // Auth
  Future<UserModel?> signIn(String email, String password) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    if (response.user != null) {
      return UserModel.fromSupabase(response.user!.toJson());
    }
    return null;
  }

  Future<UserModel?> signUp(String email, String password, String name) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {'name': name},
    );
    if (response.user != null) {
      return UserModel.fromSupabase(response.user!.toJson());
    }
    return null;
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  UserModel? getCurrentUser() {
    final user = _client.auth.currentUser;
    if (user != null) {
      return UserModel.fromSupabase(user.toJson());
    }
    return null;
  }

  Stream<UserModel?> authStateChanges() {
    return _client.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      if (user != null) {
        return UserModel.fromSupabase(user.toJson());
      }
      return null;
    });
  }

  // Notes
  Future<List<NoteModel>> fetchNotes() async {
    final response = await _client
        .from('notes')
        .select()
        .order('created_at', ascending: false);
    
    return (response as List).map((e) => NoteModel.fromSupabase(e)).toList();
  }

  Future<void> createNote(String title, String description) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not logged in');

    await _client.from('notes').insert({
      'title': title,
      'description': description,
      'user_id': userId,
    });
  }
}
