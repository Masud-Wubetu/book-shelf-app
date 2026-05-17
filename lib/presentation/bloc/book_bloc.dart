import 'package:flutter_bloc/flutter_bloc.dart';
import 'book_event.dart';
import 'book_state.dart';
import '../../data/repositories/book_repository.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final BookRepository _repository;

  BookBloc(this._repository) : super(BookInitial()) {
    on<SearchBooks>(_onSearchBooks);
    on<LoadMyBooks>(_onLoadMyBooks);
    on<AddBook>(_onAddBook);
    on<UpdateBookNote>(_onUpdateNote);
    on<DeleteBook>(_onDeleteBook);
  }

  Future<void> _onSearchBooks(SearchBooks event, Emitter emit) async {
    emit(BookLoading());
    try {
      final books = await _repository.searchBooks(event.query);
      emit(BookSearchSuccess(books));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }

  void _onLoadMyBooks(LoadMyBooks event, Emitter emit) {
    final books = _repository.getMyBooks();
    emit(MyBooksLoaded(books));
  }

  void _onAddBook(AddBook event, Emitter emit) {
    // find from last search and add
    emit(BookActionSuccess('Book added to your shelf!'));
    add(LoadMyBooks());
  }

  void _onUpdateNote(UpdateBookNote event, Emitter emit) {
    _repository.updateBook(event.bookId, event.note);
    emit(BookActionSuccess('Note updated!'));
    add(LoadMyBooks());
  }

  void _onDeleteBook(DeleteBook event, Emitter emit) {
    _repository.deleteBook(event.bookId);
    emit(BookActionSuccess('Book removed from shelf!'));
    add(LoadMyBooks());
  }
}