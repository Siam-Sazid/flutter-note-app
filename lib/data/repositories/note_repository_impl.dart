import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/supabase_remote_data_source.dart';

class NoteRepositoryImpl implements INoteRepository {
  final SupabaseRemoteDataSource _dataSource;

  NoteRepositoryImpl(this._dataSource);

  @override
  Future<List<NoteEntity>> fetchNotes() => _dataSource.fetchNotes();

  @override
  Future<void> createNote(String title, String description) =>
      _dataSource.createNote(title, description);

  @override
  Future<void> updateNote(String id, String title, String description) =>
      _dataSource.updateNote(id, title, description);

  @override
  Future<void> deleteNote(String id) => _dataSource.deleteNote(id);
}
