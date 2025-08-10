
import 'package:string_similarity/string_similarity.dart';

class CleanTextModel {
  final String originalText;
  final String cleanText;

  CleanTextModel({required this.originalText, required this.cleanText});

  factory CleanTextModel.fromOriginal(String original) {
    return CleanTextModel(
      originalText: original,
      cleanText: removeTashkeel(original),
    );
  }

  static String removeTashkeel(String input) {
    final tashkeelRegex = RegExp('[\u064B-\u0652]');
    final cleaned = input
        .replaceAll(tashkeelRegex, '')
        .replaceAll(RegExp(r'[^\w\sء-ي]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return cleaned;
  }

  static double similarityPercentage(String original, String result) {
    final originalClean = removeTashkeel(original);
    final resultClean = removeTashkeel(result);

    return originalClean.similarityTo(resultClean) * 100;
  }
}
