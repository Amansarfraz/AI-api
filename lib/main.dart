import 'package:flutter/material.dart';
import 'pollinations_image_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Image Generator',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const PollinationsImageScreen(),
    );
  }
}
