
import 'dart:io';

import 'package:alhekmah/service/voice_service.dart';
import 'package:alhekmah/view/createaccount/bolc/event_voice.dart';
import 'package:alhekmah/view/createaccount/bolc/state_voice.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:string_similarity/string_similarity.dart';

class VoiceBloc extends Bloc<VoiceEvent, VoiceState> {
  final VoiceService voiceService;
  final String originalText;

  final AudioRecorder _recorder = AudioRecorder();
  String? _filePath;
  bool isProcessing = false;

  VoiceBloc({required this.voiceService, required this.originalText})
      : super(VoiceInitial()) {
    print("VoiceBloc created");

    on<StartRecordingEvent>((event, emit) async {
      print("StartRecordingEvent received");

      final micStatus = await Permission.microphone.request();
      print("Microphone permission status: $micStatus");
      if (!micStatus.isGranted) {
        emit(VoiceFailure('لم يتم منح صلاحية الميكروفون'));
        return;
      }

      try {
        final dir = await getTemporaryDirectory();

        // اضبط مسار وحجم الملف بشكل صحيح مع الامتداد المتوافق
        _filePath = '${dir.path}/recording.wav';

        print("Starting recording, file path: $_filePath");

        await _recorder.start(
          RecordConfig(
            encoder: AudioEncoder.wav,
            sampleRate: 44100,
            bitRate: 128000,
          ),
          path: _filePath!,
        );

        emit(VoiceRecording());
        print("Recording started");
      } catch (e) {
        print("Error during start recording: $e");
        emit(VoiceFailure('حدث خطأ أثناء بدء التسجيل: $e'));
      }
    });

    on<StopRecordingEvent>((event, emit) async {
      print("StopRecordingEvent received");

      if (isProcessing) {
        print("⚠️ عملية جارية بالفعل، تجاهل الطلب.");
        return;
      }

      isProcessing = true;

      try {
        final path = await _recorder.stop();
        print("Recording stopped, file path: $path");
        emit(VoiceTranscribing());

        if (path == null) {
          emit(VoiceFailure('فشل في إيقاف التسجيل أو مسار الملف غير صالح'));
          isProcessing = false;
          return;
        }

        final file = File(path);
        if (!file.existsSync()) {
          emit(VoiceFailure('ملف التسجيل غير موجود'));
          isProcessing = false;
          return;
        }

        final fileSize = await file.length();
        print('File size before upload: $fileSize bytes');

        final uploadUrl = await voiceService.uploadAudio(file);
        print("Audio uploaded, URL: $uploadUrl");

        final transcriptId = await voiceService.transcribeAudio(uploadUrl);
        print("Transcription requested, ID: $transcriptId");

        // 💡 التعديل هنا: استدعاء getTranscript بدلاً من transcribeAudio
        final resultText = await voiceService.getTranscript(transcriptId);
        print("Transcription result received: $resultText");

        final similarity = originalText.similarityTo(resultText) * 100;
        print("Similarity calculated: $similarity%");

        emit(VoiceSuccess(originalText, resultText, similarity));
      } catch (e) {
        print("Error during stop recording or transcription: $e");
        emit(VoiceFailure('حدث خطأ: $e'));
      } finally {
        isProcessing = false;
      }
    });
  }
}
