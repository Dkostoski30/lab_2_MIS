import 'package:flutter/material.dart';
import '../service/favorites_repository.dart';
import '../model/meal_summary.dart';
import '../widgets/meal_item.dart';
import 'meal_detail.dart';

class FavoritesScreen extends StatelessWidget {
  final FavoritesRepository _favoritesRepo = FavoritesRepository();

  FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Омилени рецепти'),
      ),
      body: StreamBuilder<List<MealSummary>>(
        stream: _favoritesRepo.getFavorites(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Немате омилени рецепти'),
            );
          }

          final favorites = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final meal = favorites[index];

              return MealGridItem(
                meal: meal,
                onTap: () {
                  // Navigate to meal detail screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealDetailScreen(mealId: meal.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
