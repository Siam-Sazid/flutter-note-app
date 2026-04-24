import '../repositories/note_repository.dart';

class DeleteNoteUseCase {
  final INoteRepository repository;

  DeleteNoteUseCase(this.repository);

  Future<void> call(String id) {
    return repository.deleteNote(id);
  }
}
