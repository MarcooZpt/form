import 'package:flutter/material.dart';
import 'form_page_login.dart';
import 'form_page_register.dart';

void main() {
  runApp(const MyApp());
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp sebagai pembungkus aplikasi
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Form Login Register',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),

      // Halaman pertama
      home: const LoginPage(),
    );
  }
}