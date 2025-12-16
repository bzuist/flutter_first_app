class Note {
  final String id;
  String title;
  String text;

  Note({
    required this.id,
    required this.title,
    required this.text,
  });

  // Для хранения в SharedPreferences
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'text': text,
      };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
        id: json['id'],
        title: json['title'],
        text: json['text'],
      );
}
