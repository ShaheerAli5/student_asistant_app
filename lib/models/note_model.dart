class NoteModel {
  final String id;
  final String title;
  final String subject;
  final String content;
  final DateTime lastEdited;
  final List<String> tags;
  final bool isFavorite;

  NoteModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.content,
    required this.lastEdited,
    required this.tags,
    this.isFavorite = false,
  });

  NoteModel copyWith({
    String? title,
    String? subject,
    String? content,
    DateTime? lastEdited,
    List<String>? tags,
    bool? isFavorite,
  }) {
    return NoteModel(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      content: content ?? this.content,
      lastEdited: lastEdited ?? this.lastEdited,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
