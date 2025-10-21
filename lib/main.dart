import 'package:flutter/material.dart';
import 'package:http_request/service/cat_service.dart';
import 'package:http_request/view/cat_view.dart';

void main() {
  CatService catService = CatService();
  catService.fetchCatData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CatView(),
    );
  }
}
