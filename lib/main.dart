import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/home_screen.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: HomeScreen.routeName,

      routes: {HomeScreen.routeName: (_) => HomeScreen()},

      theme: ThemeData(scaffoldBackgroundColor: Colors.transparent),

      themeMode: ThemeMode.dark,
    );
  }
}
