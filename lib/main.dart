import 'package:flutter/material.dart';
import 'package:jurnal_modul_6/main_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jurnal Modul 6',
      theme: ThemeData(
      ),
      home: MyWidget(),
    );
  }
}