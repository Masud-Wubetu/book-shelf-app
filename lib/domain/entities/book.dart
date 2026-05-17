import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final String id;
  final String title;
  final String author;
  final String? coverId;
  final String? year;
  final String? description;
  final bool isInMyList;
  final String? myNote;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    this.coverId,
    this.year,
    this.description,
    this.isInMyList = false,
    this.myNote,
  });

  String get coverUrl =>
      'https://covers.openlibrary.org/b/id/$coverId-M.jpg';

  @override
  List<Object?> get props =>
      [id, title, author, coverId, year, isInMyList, myNote];
}