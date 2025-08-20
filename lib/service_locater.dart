

import 'package:alhekmah/service/voice_service.dart';
import 'package:alhekmah/view/Listeningandrecordinghadith/bloc/bloc.dart';
import 'package:alhekmah/view/createaccount/auth/bloc.dart';
import 'package:alhekmah/view/createaccount/auth_service.dart';
import 'package:alhekmah/view/hadith/bloc/bloc.dart';
import 'package:alhekmah/view/type/bloc/bloc.dart';
import 'package:alhekmah/view/type/book_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';


final sl = GetIt.instance;

Future<void> initDependencies() async {
  
   sl.registerLazySingleton<Dio>(() => Dio(
    BaseOptions(
      baseUrl: dotenv.env['BASE_URL']!,
      contentType: 'application/json',
    ),
  ));

  sl.registerLazySingleton<AuthService>(() => AuthService(sl<Dio>()));

  sl.registerFactory<SignupBloc>(() => SignupBloc(sl<AuthService>()));

  sl.registerLazySingleton<BookDioService>(() => BookDioService(sl<Dio>()));

  sl.registerFactory<BooksBloc>(() => BooksBloc(sl<BookDioService>()));

  sl.registerFactory<HadithBloc>(() => HadithBloc(sl<BookDioService>()));

  sl.registerLazySingleton<VoiceService>(() => VoiceService());

  sl.registerFactory<VoiceBloc>(() => VoiceBloc(voiceService: sl<VoiceService>(),

  originalText: '''" إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ وَإنَّمَا لِكُلِّ امْرِىءٍ مَا نَوَى
'''
    ),
  );

    
}
