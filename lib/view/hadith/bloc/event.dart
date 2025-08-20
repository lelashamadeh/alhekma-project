
import 'package:equatable/equatable.dart';

abstract class HadithEvent extends Equatable {
  const HadithEvent();
  @override
  List<Object> get props => [];
}
class FetchHadithsForBook extends HadithEvent {
  final int bookId;
  const FetchHadithsForBook({required this.bookId});
  @override
  List<Object> get props => [bookId];
}