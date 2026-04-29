import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/provider/weather_provider.dart'
    show WeatherProvider;
import 'package:weather_app/routes/myroutes.dart';
import 'package:weather_app/screens/home_screen.dart';
import 'package:weather_app/screens/search_screen.dart';
import 'package:weather_app/screens/splash_screen.dart';
import 'package:weather_app/screens/welcome_screen.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(textTheme: GoogleFonts.montserratTextTheme()),
      debugShowCheckedModeBanner: false,
      initialRoute: MyRoutes.splash,
      routes: {
        MyRoutes.home: (context) => HomeScreen(),
        MyRoutes.login: (context) => WelcomeScreen(),
        MyRoutes.search: (context) => SearchScreen(),
        MyRoutes.splash:(context)=>SplashScreen(),
      },
    );
  }
}
