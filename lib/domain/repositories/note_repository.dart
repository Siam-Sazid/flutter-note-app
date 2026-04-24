import '../entities/note_entity.dart';

abstract class INoteRepository {
  Future<List<NoteEntity>> fetchNotes();
  Future<void> createNote(String title, String description);
  Future<void> updateNote(String id, String title, String description);
  Future<void> deleteNote(String id);
}
