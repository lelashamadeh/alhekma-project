
class TranscriptionResult {
  final String originalText;   // النص المخزن عندك (الأصلي)
  final String rawText;        // النص المحول من التسجيل (الخام)
  final String cleanText;      // النص المحول بعد تنظيف التشكيل وغيره (اختياري)
  final double similarity;     // نسبة التشابه بين originalText و النص المحول

  TranscriptionResult({
    required this.originalText,
    required this.rawText,
    required this.cleanText,
    required this.similarity,
  });
}
