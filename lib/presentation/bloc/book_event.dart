import 'package:equatable/equatable.dart';

abstract class BookEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchBooks extends BookEvent {
  final String query;
  SearchBooks(this.query);
  @override
  List<Object?> get props => [query];
}

class LoadMyBooks extends BookEvent {}

class AddBook extends BookEvent {
  final String bookId;
  AddBook(this.bookId);
}

class UpdateBookNote extends BookEvent {
  final String bookId;
  final String note;
  UpdateBookNote(this.bookId, this.note);
}

class DeleteBook extends BookEvent {
  final String bookId;
  DeleteBook(this.bookId);
}