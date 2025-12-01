import 'package:flutter/material.dart';
import 'package:todo_app/dashboard_screen.dart';
import 'package:todo_app/login_screen.dart';
import 'package:todo_app/splash_screen.dart';
import 'package:todo_app/registration_screen.dart';

void main() {
  runApp(const MyApp());
}
var curretUserName;
var w;
var h;
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    w=MediaQuery.of(context).size.width;
    h=MediaQuery.of(context).size.height;
    return MaterialApp(
      title: 'Flutter Demo',
      home: DashboardScreenPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
