import '../repositories/note_repository.dart';

class UpdateNoteUseCase {
  final INoteRepository repository;

  UpdateNoteUseCase(this.repository);

  Future<void> call(String id, String title, String description) {
    return repository.updateNote(id, title, description);
  }
}
