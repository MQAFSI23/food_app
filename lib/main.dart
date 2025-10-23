import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:food_app/screens/home_screen.dart';
import 'package:food_app/utilities/utils.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food App',
      theme: ThemeData(
        textTheme: GoogleFonts.oxygenTextTheme(
            Theme.of(context).textTheme,
          ).apply(
            bodyColor: white,
            displayColor: white,
        ),
        scaffoldBackgroundColor: bgcolor,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSwatch(
          brightness: Brightness.dark,
          primarySwatch: Colors.green,
        ).copyWith(
          primary: primaryclr,
          secondary: primaryclr,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}