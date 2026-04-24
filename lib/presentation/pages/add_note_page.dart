import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../providers/notes_provider.dart';
import '../../domain/entities/note_entity.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';

class AddNotePage extends HookConsumerWidget {
  final NoteEntity? note;
  const AddNotePage({super.key, this.note});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final titleController = useTextEditingController(text: note?.title);
    final descriptionController = useTextEditingController(text: note?.description);
    final noteState = ref.watch(noteControllerProvider);
    
    final titleLocalError = useState<String?>(null);
    final descriptionLocalError = useState<String?>(null);

    return Scaffold(
      appBar: AppBar(title: Text(note == null ? 'Add Note' : 'Edit Note')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextField(
                controller: titleController,
                label: 'Title',
                errorText: titleLocalError.value,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: descriptionController,
                label: 'Description',
                maxLines: 5,
                errorText: descriptionLocalError.value,
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: note == null ? 'Save Note' : 'Update Note',
                isLoading: noteState.isLoading,
                onPressed: () async {
                  // Reset local errors
                  titleLocalError.value = null;
                  descriptionLocalError.value = null;

                  bool hasError = false;
                  if (titleController.text.isEmpty) {
                    titleLocalError.value = 'Please enter title';
                    hasError = true;
                  }
                  if (descriptionController.text.isEmpty) {
                    descriptionLocalError.value = 'Please enter description';
                    hasError = true;
                  }

                  if (!hasError) {
                    final notifier = ref.read(noteControllerProvider.notifier);
                    if (note == null) {
                      await notifier.addNote(
                            titleController.text,
                            descriptionController.text,
                          );
                    } else {
                      await notifier.updateNote(
                            note!.id,
                            titleController.text,
                            descriptionController.text,
                          );
                    }
                    
                    final currentState = ref.read(noteControllerProvider);
                    if (currentState.hasError) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error: ${currentState.error}'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    } else {
                      if (context.mounted) context.pop();
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
