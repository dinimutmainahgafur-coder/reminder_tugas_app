import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reminder Tugas',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor:
            Colors.white,

        appBarTheme:
            const AppBarTheme(
          backgroundColor:
              Colors.white,
          elevation: 1,
          centerTitle: true,

          iconTheme: IconThemeData(
            color: Colors.black, ),
          titleTextStyle:
              TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      home: const HomePage(),
    );
  }
}