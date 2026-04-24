import '../entities/note_entity.dart';
import '../repositories/note_repository.dart';

class GetNotesUseCase {
  final INoteRepository repository;

  GetNotesUseCase(this.repository);

  Future<List<NoteEntity>> call() {
    return repository.fetchNotes();
  }
}
