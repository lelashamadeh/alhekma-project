
import 'package:alhekmah/view/hadith/bloc/event.dart';
import 'package:alhekmah/view/hadith/bloc/state.dart';
import 'package:alhekmah/view/type/book_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HadithBloc extends Bloc<HadithEvent, HadithState> {
  final BookDioService _bookDioService;

  HadithBloc(this._bookDioService) : super(HadithInitial()) {
    on<FetchHadithsForBook>(_onFetchHadithsForBook);
  }

  void _onFetchHadithsForBook(
      FetchHadithsForBook event, Emitter<HadithState> emit) async {
    emit(HadithLoading());
    try {
      final hadiths = await _bookDioService.getHadithsForBook(event.bookId);
      emit(HadithLoaded(hadiths));
    } catch (e) {
      emit(HadithError( e.toString()));
    }
  }
}