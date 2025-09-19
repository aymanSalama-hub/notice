import 'package:flutter/material.dart';
import 'package:notearb_app/counter_prpvider/counter_provider.dart';
import 'package:notearb_app/screens/home.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ملاحظاتي',
      home: HomeScreen(),
    );
  }
}
