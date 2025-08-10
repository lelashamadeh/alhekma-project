// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:record/record.dart';
// import 'package:http/http.dart' as http;
// import 'package:string_similarity/string_similarity.dart';

// class VoiceToTextPage extends StatefulWidget {
//   @override
//   State<VoiceToTextPage> createState() => _VoiceToTextPageState();
// }

// class _VoiceToTextPageState extends State<VoiceToTextPage> {
//   final AudioRecorder _recorder = AudioRecorder();
//   bool _isRecording = false;
//   String? _filePath;
//   String _transcribedText = '';
//   String _originalText = 'الراحمون يرحمهم الرحمن ارحموا من في الأرض يرحمكم من في السماء';
//   double _similarity = 0.0;

//   final String _apiKey = 'e369768d4d69426ca12febdb5c423867'; 

//   Future<void> _startRecording() async {
//     final hasPermission = await _recorder.hasPermission();
//     if (!hasPermission) {
//       final micStatus = await Permission.microphone.request();
//       if (!micStatus.isGranted) return;
//     }

//     final dir = await getTemporaryDirectory();
//     _filePath = '${dir.path}/recording.wav';

//     await _recorder.start(
//       RecordConfig(
//         encoder: AudioEncoder.wav,
//         sampleRate: 44100,
//         bitRate: 128000,
//       ),
//       path: _filePath!,
//     );

//     setState(() {
//       _isRecording = true;
//     });
//   }

//  Future<void> _stopRecording() async {
//   await _recorder.stop();
//   setState(() {
//     _isRecording = false;
//   });

//   await _processTranscription();
// }

//   Future<String?> _uploadFile(File audioFile) async {
//     final uri = Uri.parse('https://api.assemblyai.com/v2/upload');
//     final request = http.Request('POST', uri)
//       ..headers['authorization'] = _apiKey
//       ..bodyBytes = await audioFile.readAsBytes();

//     final streamedResponse = await request.send();
//     final response = await http.Response.fromStream(streamedResponse);

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body)['upload_url'];
//     } else {
//       print('خطأ في رفع الملف: ${response.body}');
//       return null;
//     }
//   }

//   Future<String?> _requestTranscription(String audioUrl) async {
//     final uri = Uri.parse('https://api.assemblyai.com/v2/transcript');
//     final response = await http.post(
//       uri,
//       headers: {
//         'authorization': _apiKey,
//         'content-type': 'application/json',
//       },
//       body: jsonEncode({'audio_url': audioUrl, 'language_code': 'ar'}),
//     );

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body)['id'];
//     } else {
//       print('فشل بدء التفريغ: ${response.body}');
//       return null;
//     }
//   }

//   Future<String?> _pollResult(String transcriptId) async {
//     final uri = Uri.parse('https://api.assemblyai.com/v2/transcript/$transcriptId');

//     while (true) {
//       final response = await http.get(uri, headers: {'authorization': _apiKey});
//       final data = jsonDecode(response.body);

//       if (data['status'] == 'completed') {
//         return data['text'];
//       } else if (data['status'] == 'error') {
//         print('خطأ: ${data['error']}');
//         return null;
//       }

//       await Future.delayed(Duration(seconds: 3));
//     }
//   }

//   void _compareTexts(String original, String result) {
//     final similarity = original.similarityTo(result) * 100;

//     setState(() {
//       _similarity = similarity;
//     });
//   }

//   Future<void> _processTranscription() async {
//     if (_filePath == null) return;

//     final file = File(_filePath!);
//     final uploadUrl = await _uploadFile(file);
//     if (uploadUrl == null) return;

//     final transcriptId = await _requestTranscription(uploadUrl);
//     if (transcriptId == null) return;

//     final resultText = await _pollResult(transcriptId);
//     if (resultText == null) return;

//     setState(() {
//       _transcribedText = resultText;
//     });

//     _compareTexts(_originalText, resultText);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('تسجيل الصوت')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: _isRecording ? _stopRecording : _startRecording,
//               child: Text(_isRecording ? 'إيقاف التسجيل' : 'بدء التسجيل'),
//             ),
           
           
//             SizedBox(height: 16),
//             Text('النص الناتج:', style: TextStyle(fontWeight: FontWeight.bold)),
//             Text(_transcribedText),
//             SizedBox(height: 16),
//             Text('النص الأصلي:', style: TextStyle(fontWeight: FontWeight.bold)),
//             Text(_originalText),
//             SizedBox(height: 16),
//             Text(
//               'نسبة التشابه: ${_similarity.toStringAsFixed(2)}%',
//               style: TextStyle(fontSize: 20, color: Colors.green),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
