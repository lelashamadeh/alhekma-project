

import 'package:alhekmah/view/type/book_model.dart';
import 'package:dio/dio.dart';

class BookDioService {
  final Dio _dio;

  BookDioService(this._dio);

  Future<List<BookModel>> getAllBooks() async {
    try {
      final response = await _dio.get('/books');
      if (response.statusCode == 200) {
        List<dynamic> jsonList = response.data;
        return jsonList.map((json) => BookModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load books: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Failed to get books: ${e.message}');
    }
  }

  Future<BookModel> getBookById(int id) async {
    try {
      final response = await _dio.get('/books/$id');
      if (response.statusCode == 200) {
        return BookModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load book: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Failed to get book with id $id: ${e.message}');
    }
  }

  Future<List<dynamic>> getHadithsForBook(int id) async {
    
  try {
   final book = await getBookById(id);

   return book.hadiths;
   } catch (e) {
    throw Exception('Failed to get hadiths for book with id $id: ${e.toString()}');
  }
 }

  Future<BookModel> createBook(BookModel book) async {
    try {
      final response = await _dio.post(
        '/books',
        data: book.toJson(),
      );
      if (response.statusCode == 201) {
        return BookModel.fromJson(response.data);
      } else {
        throw Exception('Failed to create book: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Failed to create book: ${e.message}');
    }
  }
}
