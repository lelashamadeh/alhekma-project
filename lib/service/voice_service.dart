
import 'dart:convert';
import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class VoiceService {
  
  final String apiKey = dotenv.env['APIKEY'] ?? '';
  final String baseUrl = dotenv.env['API_URL'] ?? '';

  
  Future<String> uploadAudio(File audioFile) async {
    print("uploadAudio called with file: ${audioFile.path}");

    if (!audioFile.existsSync()) {
      throw Exception(" ملف الصوت غير موجود بالمسار: ${audioFile.path}");
    }

    final uri = Uri.parse('$baseUrl/upload');

    final fileBytes = await audioFile.readAsBytes();

    final response = await http.post(
      uri,
      headers: {
        'Authorization': apiKey,
        'Content-Type': 'application/octet-stream',
      },
      body: fileBytes,
    );
    
    print("Upload response status: ${response.statusCode}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final uploadUrl = data['upload_url'];

      if (uploadUrl is String && (uploadUrl.startsWith('http://') || uploadUrl.startsWith('https://'))) {
        print("Upload successful, upload_url: $uploadUrl");
        return uploadUrl;
      } else {
        print("Upload successful, but upload_url is invalid: $uploadUrl");
        throw Exception("فشل رفع الصوت: الرابط غير صالح.");
      }
    } else {
      print("Upload failed, response body: ${response.body}");
      throw Exception('فشل رفع الصوت: ${response.statusCode}');
    }
  }

  
  Future<String> transcribeAudio(String uploadUrl) async {
    final uri = Uri.parse('$baseUrl/transcript');
    print("Sending transcription request to $uri with audio_url: $uploadUrl");

    final response = await http.post(
      uri,
      headers: {
        'Authorization': apiKey,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'audio_url': uploadUrl,
        'language_code': 'ar'
      }),
    );

    print("Transcription request response status: ${response.statusCode}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("Transcription requested successfully, id: ${data['id']}");
      return data['id'];
    } else {
      print("Transcription request failed, body: ${response.body}");
      throw Exception('فشل إرسال طلب التحويل: ${response.body}');
    }
  }

  
  Future<String> getTranscript(String transcriptId) async {
    final uri = Uri.parse('$baseUrl/transcript/$transcriptId');
    
    int attempts = 0;
    const maxAttempts = 30; 
    while (attempts < maxAttempts) {
      final response = await http.get(uri, headers: {'authorization': apiKey});
      if (response.statusCode != 200) {
        throw Exception('فشل جلب النص: ${response.statusCode}');
      }
      final data = jsonDecode(response.body);
      print("Transcription status: ${data['status']}");

      final status = data['status'];
      if (status == 'completed') {
        final text = data['text'] ?? '';
        if (text.trim().isNotEmpty) {
           print("Transcription text: $text");
          return text;
        } else {
          throw Exception('فشل التحويل: لم يتم اكتشاف نص في التسجيل.');
        }
      } else if (status == 'error') {
        print("Transcription failed with error: ${data['error']}");
        throw Exception('فشل التحويل: ${data['error']}');
      } else {
        await Future.delayed(const Duration(seconds: 2));
        attempts++;
      }
    }
    throw Exception('فشل التحويل: تجاوز الحد الأقصى لوقت الانتظار.');
  }
}
