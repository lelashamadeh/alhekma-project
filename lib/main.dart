import 'package:alhekmah/service_locater.dart';
import 'package:alhekmah/view/Listeningandrecordinghadith/bloc/bloc.dart';
import 'package:alhekmah/view/Listeningandrecordinghadith/repetition1_page.dart';
import 'package:alhekmah/view/createaccount/auth/bloc.dart';
import 'package:alhekmah/view/hadith/bloc/bloc.dart';
import 'package:alhekmah/view/listiningpackages/bouquet_page.dart';
import 'package:alhekmah/view/splashpages/splash_screen.dart';
import 'package:alhekmah/view/type/bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';




Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  await initDependencies();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
  providers: [

    BlocProvider<SignupBloc>(
      create: (_) => sl<SignupBloc>(),
    ),
    
    BlocProvider<BooksBloc>(
      create: (_) => sl<BooksBloc>()),

     BlocProvider<HadithBloc>(
      create: (_) => sl<HadithBloc>(),
    ),

     BlocProvider<HadithBloc>(
       create: (_) => sl<HadithBloc>(),
    ), 

    BlocProvider<VoiceBloc>(
      create: (_) => sl<VoiceBloc>(),
    ),
    
  ],
  child: MaterialApp(
    debugShowCheckedModeBanner: false,
    home:BouquetPage()
    //Repetition1Page(),
    //SplashScreen(),
  ),
);
  }
  }
