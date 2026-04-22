import '../../domain/entities/note_entity.dart';

class NoteModel extends NoteEntity {
  NoteModel({
    required super.id,
    required super.title,
    required super.description,
    required super.userId,
    required super.createdAt,
  });

  factory NoteModel.fromSupabase(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'].toString(),
      title: map['title'],
      description: map['description'],
      userId: map['user_id'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'user_id': userId,
    };
  }
}
