import 'package:flutter/material.dart';
import 'package:meal_app/screens/category_screen.dart';


void main() {
  runApp(const MealApp());
}

class MealApp extends StatelessWidget {
  const MealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meals App Lab 2 221189',
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      home: const CategoriesScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
