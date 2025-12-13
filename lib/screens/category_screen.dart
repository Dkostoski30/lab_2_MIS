import 'package:flutter/material.dart';
import 'package:meal_app/screens/random_meal.dart';

import '../model/category.dart';
import '../service/api_service.dart';
import '../widgets/category_card.dart';
import 'favorites_screen.dart';
import 'meals_by_category_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService api = ApiService();
  List<CategoryModel> _categories = [];
  String _query = '';
  bool _loading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() { _loading = true; _error = ''; });
    try {
      final cats = await api.fetchCategories();
      setState(() { _categories = cats; });
    } catch (e) {
      setState(() { _error = e.toString(); });
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _categories.where((c) => c.name.toLowerCase().contains(_query.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Омилени рецепти',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FavoritesScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.casino),
            tooltip: 'Random Recipe',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RandomMealScreen()),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error.isNotEmpty
          ? Center(child: Text('Error: $_error'))
          : Column(
        children: [
          SearchBar(hintText: 'Пребарај категории...', onChanged: (v) => setState(() { _query = v; })),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: filtered.length,
              itemBuilder: (c, i) {
                final cat = filtered[i];
                return CategoryCard(
                  category: cat,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MealsByCategoryScreen(category: cat.name)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
