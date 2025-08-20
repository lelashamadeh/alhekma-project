
import 'package:alhekmah/view/type/bloc/event.dart';
import 'package:alhekmah/view/type/bloc/state.dart';
import 'package:alhekmah/view/type/book_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  final BookDioService _bookDioService;

  BooksBloc(this._bookDioService) : super(BooksInitial()) {
    on<FetchBooks>(_onFetchBooks);
  }

  void _onFetchBooks(FetchBooks event, Emitter<BooksState> emit) async {
    emit(BooksLoading());
    try {
      final books = await _bookDioService.getAllBooks();
      emit(BooksLoaded(books));
    } catch (e) {
      emit(BooksError(e.toString()));
    }
  }
}
