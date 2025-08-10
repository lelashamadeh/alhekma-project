



import 'package:alhekmah/service/voice_service.dart';
import 'package:alhekmah/view/createaccount/bolc/bloc_voice.dart';
import 'package:get_it/get_it.dart';


final sl = GetIt.instance;

Future<void> initDependencies() async {
  // تسجيل الـ service كـ Lazy Singleton (مرة وحدة)
  sl.registerLazySingleton<VoiceService>(() => VoiceService());

  // تسجيل الـ Bloc كـ Factory (كل مرة جديد)
  
  sl.registerFactory<VoiceBloc>(() => VoiceBloc(
  voiceService: sl<VoiceService>(),
  originalText: '''" إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ وَإنَّمَا لِكُلِّ امْرِىءٍ مَا نَوَى
'''
    ),
  );
}
