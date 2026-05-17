import 'package:equatable/equatable.dart';
import '../../data/models/book_model.dart';

abstract class BookState extends Equatable {
  @override
  List<Object?> get props => [];
}

class BookInitial extends BookState {}
class BookLoading extends BookState {}

class BookSearchSuccess extends BookState {
  final List<BookModel> books;
  BookSearchSuccess(this.books);
  @override
  List<Object?> get props => [books];
}

class MyBooksLoaded extends BookState {
  final List<BookModel> books;
  MyBooksLoaded(this.books);
  @override
  List<Object?> get props => [books];
}

class BookError extends BookState {
  final String message;
  BookError(this.message);
  @override
  List<Object?> get props => [message];
}

class BookActionSuccess extends BookState {
  final String message;
  BookActionSuccess(this.message);
}