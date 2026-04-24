import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/entities/note_entity.dart';
import 'usecase_providers.dart';

final notesListProvider = FutureProvider<List<NoteEntity>>((ref) {
  return ref.watch(getNotesUseCaseProvider).call();
});

class NoteController extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  NoteController(this._ref) : super(const AsyncValue.data(null));

  Future<void> addNote(String title, String description) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _ref.read(addNoteUseCaseProvider).call(title, description);
      _ref.invalidate(notesListProvider);
    });
  }

  Future<void> updateNote(String id, String title, String description) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _ref.read(updateNoteUseCaseProvider).call(id, title, description);
      _ref.invalidate(notesListProvider);
    });
  }

  Future<void> deleteNote(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _ref.read(deleteNoteUseCaseProvider).call(id);
      _ref.invalidate(notesListProvider);
    });
  }
}

final noteControllerProvider = StateNotifierProvider<NoteController, AsyncValue<void>>((ref) {
  return NoteController(ref);
});
