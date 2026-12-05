import 'package:bmi/screens/input_page.dart';
import 'package:bmi/screens/result_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI calculator',

      theme:
          ThemeData.dark(
            // colorScheme: .fromSeed(seedColor: Color.fromARGB(255, 4, 5, 14)),
          ).copyWith(
            sliderTheme: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.white,
              inactiveTrackColor: Color(0xFF8D8E98),
              thumbColor: Color(0xFFEB1555),
              overlayColor: Color(0x29EB1555),
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 15.0),
              overlayShape: RoundSliderOverlayShape(overlayRadius: 30.0),
            ),
            scaffoldBackgroundColor: Color(0xFF0A0E21),
            cardColor: const Color(0xFF1D1E33),
            // textTheme: const TextTheme(
            //   bodyLarge: TextStyle(color: Color(0xFFFFFFFF)),
            //   bodyMedium: TextStyle(color: Color(0xFFFFFFFF)),
            //   bodySmall: TextStyle(color: Color(0xFFFFFFFF)),
            // ),
            // 3. Specific widget themes
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF0A0E21),
              foregroundColor: Color(0xFFFFFFFF),
              // surfaceTintColor: Color(0x00000000),
              elevation: 1.0,
            ),
          ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: 'BMI CALCULATOR'),
        '/result': (context) => const ResultPage(),
      },
    );
  }
}
