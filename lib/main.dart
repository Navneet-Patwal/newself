import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:khud/splashscreen/splash_screen.dart';
void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  //Any kind of logic to setup before user
  await Future.delayed(Duration(milliseconds:100 ));
  FlutterNativeSplash.remove();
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


