import 'package:flutter/material.dart';

import '../service/api_service.dart';
import 'meal_detail.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  final ApiService api = ApiService();
  bool loading = true;
  String? mealId;

  @override
  void initState() {
    super.initState();
    _loadRandom();
  }

  Future<void> _loadRandom() async {
    setState(() => loading = true);
    try {
      final meal = await api.fetchRandomMeal();
      setState(() { mealId = meal.id; });

      if (mealId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: mealId!)));
        });
      }
    } catch (e) {

    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Random Recipe')),
      body: Center(
        child: loading ? const CircularProgressIndicator() : ElevatedButton(onPressed: _loadRandom, child: const Text('Get another random')),
      ),
    );
  }
}
