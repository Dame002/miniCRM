import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() => runApp(const MiniCRM());

class MiniCRM extends StatelessWidget {
  const MiniCRM({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini CRM',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}