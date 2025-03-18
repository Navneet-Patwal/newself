import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:khud/splashscreen/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'database/supabase.dart';


void main() async {
  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Color(0xFFF7E739),
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Color(0xFFF7E739),
      systemNavigationBarIconBrightness: Brightness.dark
    ));


    return MaterialApp(
      title: 'New Self',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF7E739)
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}


