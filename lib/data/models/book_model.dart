import '../../domain/entities/book.dart';

class BookModel extends Book {
  const BookModel({
    required super.id,
    required super.title,
    required super.author,
    super.coverId,
    super.year,
    super.description,
    super.isInMyList,
    super.myNote,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['key'] ?? '',
      title: json['title'] ?? 'Unknown Title',
      author: (json['author_name'] as List?)?.first ?? 'Unknown Author',
      coverId: json['cover_i']?.toString(),
      year: json['first_publish_year']?.toString(),
      description: json['subject']?.first ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'key': id,
    'title': title,
    'author': author,
    'cover_i': coverId,
    'first_publish_year': year,
    'description': description,
    'isInMyList': isInMyList,
    'myNote': myNote,
  };

  BookModel copyWith({
    String? note,
    bool? isInMyList,
  }) {
    return BookModel(
      id: id,
      title: title,
      author: author,
      coverId: coverId,
      year: year,
      description: description,
      isInMyList: isInMyList ?? this.isInMyList,
      myNote: note ?? myNote,
    );
  }
}