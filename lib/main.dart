import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:meal_app/screens/category_screen.dart';
import 'package:meal_app/service/firebase_service.dart';
import 'package:meal_app/service/messaging_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebaseService.init();

  await NotificationService().init();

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
