import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:logger/logger.dart';
import '../models/user_model.dart';
import '../models/note_model.dart';

class SupabaseRemoteDataSource {
  final SupabaseClient _client;
  final Logger _logger = Logger();

  SupabaseRemoteDataSource(this._client);

  // Auth
  Future<UserModel?> signIn(String email, String password) async {
    _logger.i('Attempting sign in for email: $email');
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user != null) {
        _logger.i('Sign in successful for email: $email');
        return UserModel.fromSupabase(response.user!.toJson());
      }
      _logger.w('Sign in failed for email: $email - No user returned');
      return null;
    } catch (e) {
      _logger.e('Error during sign in for email: $email', error: e);
      rethrow;
    }
  }

  Future<UserModel?> signUp(String email, String password, String name) async {
    _logger.i('Attempting sign up for email: $email');
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );
      if (response.user != null) {
        _logger.i('Sign up successful for email: $email');
        return UserModel.fromSupabase(response.user!.toJson());
      }
      _logger.w('Sign up failed for email: $email - No user returned');
      return null;
    } catch (e) {
      _logger.e('Error during sign up for email: $email', error: e);
      rethrow;
    }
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
    _logger.i('Fetching notes from Supabase');
    try {
      final response = await _client
          .from('notes')
          .select()
          .order('created_at', ascending: false);
      
      final notes = (response as List).map((e) => NoteModel.fromSupabase(e)).toList();
      _logger.i('Successfully fetched ${notes.length} notes');
      return notes;
    } catch (e) {
      _logger.e('Error fetching notes', error: e);
      rethrow;
    }
  }

  Future<void> createNote(String title, String description) async {
    _logger.i('Creating a new note: $title');
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      _logger.e('User not logged in while creating note');
      throw Exception('User not logged in');
    }

    try {
      await _client.from('notes').insert({
        'title': title,
        'description': description,
        'user_id': userId,
      });
      _logger.i('Successfully created note: $title');
    } catch (e) {
      _logger.e('Error creating note: $title', error: e);
      rethrow;
    }
  }

  Future<void> updateNote(String id, String title, String description) async {
    final intId = int.parse(id);
    _logger.i('Attempting to update note ID: $intId with title: $title');
    try {
      final response = await _client.from('notes').update({
        'title': title,
        'description': description,
      }).eq('id', intId).select();
      
      if (response.isEmpty) {
        _logger.w('Note update succeeded but no rows were affected. ID: $intId');
        throw Exception('No note found with ID $intId or permission denied.');
      }
      
      _logger.i('Successfully updated note: $id');
    } catch (e) {
      _logger.e('Error updating note: $id', error: e);
      rethrow;
    }
  }

  Future<void> deleteNote(String id) async {
    _logger.i('Deleting note: $id');
    try {
      await _client.from('notes').delete().eq('id', int.parse(id));
      _logger.i('Successfully deleted note: $id');
    } catch (e) {
      _logger.e('Error deleting note: $id', error: e);
      rethrow;
    }
  }
}
