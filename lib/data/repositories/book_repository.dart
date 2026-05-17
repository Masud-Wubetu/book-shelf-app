import 'package:dio/dio.dart';
import '../models/book_model.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/api_constants.dart';

class BookRepository {
  final Dio _dio = DioClient().dio;

  // READ - Search books from API
  Future<List<BookModel>> searchBooks(String query) async {
    try {
      final response = await _dio.get(
        ApiConstants.search,
        queryParameters: {'q': query, 'limit': 20},
      );
      final docs = response.data['docs'] as List;
      return docs.map((e) => BookModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  // Local CRUD (simulating a local collection)
  final List<BookModel> _myBooks = [];

  // CREATE
  void addBook(BookModel book) {
    _myBooks.add(book.copyWith(isInMyList: true));
  }

  // READ
  List<BookModel> getMyBooks() => List.unmodifiable(_myBooks);

  // UPDATE
  void updateBook(String id, String note) {
    final index = _myBooks.indexWhere((b) => b.id == id);
    if (index != -1) {
      _myBooks[index] = _myBooks[index].copyWith(note: note);
    }
  }

  // DELETE
  void deleteBook(String id) {
    _myBooks.removeWhere((b) => b.id == id);
  }
}