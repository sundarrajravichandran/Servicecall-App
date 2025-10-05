import 'package:flutter/material.dart';
import 'package:servicecall_register/welcome_page.dart';
import 'login_page.dart';
import 'entry_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: 'logo',
      routes: {
        'logo': (context) => WelcomePage(),
        'login': (context) => LoginPage(),
        'Register': (context) => EntryPage(),
      },
    );
  }
}
