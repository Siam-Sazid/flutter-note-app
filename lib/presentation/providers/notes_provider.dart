import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/entities/note_entity.dart';
import 'supabase_provider.dart';

final notesListProvider = FutureProvider<List<NoteEntity>>((ref) {
  return ref.watch(noteRepositoryProvider).fetchNotes();
});

class NoteController extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  NoteController(this._ref) : super(const AsyncValue.data(null));

  Future<void> addNote(String title, String description) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _ref.read(noteRepositoryProvider).createNote(title, description);
      _ref.invalidate(notesListProvider);
    });
  }
}

final noteControllerProvider = StateNotifierProvider<NoteController, AsyncValue<void>>((ref) {
  return NoteController(ref);
});
