import 'package:alhekmah/service_locater.dart';
import 'package:alhekmah/view/createaccount/bolc/bloc_voice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';


import 'package:alhekmah/view/Listeninghadith/repetition1_page.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  await initDependencies();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          BlocProvider<VoiceBloc>(
            create: (_) => sl<VoiceBloc>(
              
            ),
          ),
        ],
        child: Repetition1Page(),
      ),
    );
  }
}
