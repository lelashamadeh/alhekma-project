

abstract class VoiceState {}

class VoiceInitial extends VoiceState {}

class VoiceRecording extends VoiceState {}

class VoiceTranscribing extends VoiceState {}

class VoiceSuccess extends VoiceState {
  final String originalText;
  final String transcribedText;
  final double similarity;

  VoiceSuccess(this.originalText, this.transcribedText, this.similarity);
}

class VoiceFailure extends VoiceState {
  final String error;
  VoiceFailure(this.error);
}
