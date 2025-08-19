import 'package:flutter/material.dart';
import 'package:movies_starter/screens/movies_screen.dart';
import 'package:movies_starter/view_model/app_brain.dart';

//global scope
final appBrain = AppBrain();

void main() async{
  //Make sure that flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  await appBrain.initialize();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: appBrain.isDark,
      builder:(context, value, child) {
        return MaterialApp(
        theme: appBrain.isDark.value ? ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(surface: Colors.grey.shade900)
        )  : 
        ThemeData.light().copyWith(
          colorScheme: ColorScheme.light(
            surface: Colors.grey.shade300
          )
        ),
        debugShowCheckedModeBanner: false,
        home: MoviesScreen()
      );
      } 
    );
  }
}
