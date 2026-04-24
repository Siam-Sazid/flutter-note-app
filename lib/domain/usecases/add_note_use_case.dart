import '../repositories/note_repository.dart';

class AddNoteUseCase {
  final INoteRepository repository;

  AddNoteUseCase(this.repository);

  Future<void> call(String title, String description) {
    return repository.createNote(title, description);
  }
}
