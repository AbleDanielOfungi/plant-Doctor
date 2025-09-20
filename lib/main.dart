// //main.dart
// import 'package:casper/screens/splash_screen.dart';
// import 'package:casper/screens/tomato_classifier_screen.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "Tomato Classifier",
//       theme: ThemeData(primarySwatch: Colors.green),
//       home: const SplashScreen(),
//     );
//   }
// }

// main.dart
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Tomato Classifier",
      theme: ThemeData(primarySwatch: Colors.green),
      home: const SplashScreen(),
    );
  }
}
