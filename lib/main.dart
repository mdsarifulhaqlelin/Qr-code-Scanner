import 'package:flutter/material.dart';
import '../pages/first_pages.dart'; // import 'package:qr_code_scann/pages/first_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      home: const FirstHomePage(),
    );
  }
}
