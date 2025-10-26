import 'package:flutter/material.dart';
import 'home_page.dart';
import 'tentang_page.dart';
import 'layanan_page.dart';
import 'kontak_page.dart';

void main() {
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portofolio Maurix',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFA1C4FD),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF333333)),
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/tentang': (context) => const TentangPage(),
        '/layanan': (context) => const LayananPage(),
        '/kontak': (context) => const KontakPage(),
      },
    );
  }
}
