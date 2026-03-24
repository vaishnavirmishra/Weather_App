import 'package:flutter/material.dart';
import 'Activity/home.dart';
import 'Activity/loading.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      initialRoute: '/loading',
      routes: {
        '/loading': (context) => const loading(),
        '/home': (context) => const Home(),
      },
    );
  }
}