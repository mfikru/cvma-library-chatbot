import 'package:flutter/material.dart';
import 'chat_screen.dart';

void main() => runApp(const CvmaLibraryApp());

class CvmaLibraryApp extends StatelessWidget {
  const CvmaLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    const spruce = Color(0xFF1F4D3A);
    return MaterialApp(
      title: 'CVMA Library',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: spruce, primary: spruce),
        scaffoldBackgroundColor: const Color(0xFFF1F5F2),
      ),
      home: const ChatScreen(),
    );
  }
}
