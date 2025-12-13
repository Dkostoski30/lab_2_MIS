import 'package:flutter/material.dart';

import '../model/meal_summary.dart';
import '../service/api_service.dart';
import '../widgets/meal_item.dart';
import 'meal_detail.dart';
class MealsByCategoryScreen extends StatefulWidget {
  final String category;
  const MealsByCategoryScreen({super.key, required this.category});

  @override
  State<MealsByCategoryScreen> createState() => _MealsByCategoryScreenState();
}

class _MealsByCategoryScreenState extends State<MealsByCategoryScreen> {
  final ApiService api = ApiService();
  List<MealSummary> _meals = [];
  List<MealSummary> _searchResults = [];
  String _query = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final data = await api.fetchMealsByCategory(widget.category);
      setState(() {
        _meals = data;
        _searchResults = data;
      });
    } catch (e) {
      // simple handling
    } finally {
      setState(() => _loading = false);
    }
  }

  void _onSearch(String q) async {
    setState(() { _query = q; });
    if (q.trim().isEmpty) {
      setState(() { _searchResults = _meals; });
      return;
    }
    // The API search is global; filter local results OR call search endpoint and filter by category name
    final results = await api.searchMeals(q);
    // keep only those whose id is in current category list (simple approach)
    final idsInCategory = _meals.map((e) => e.id).toSet();
    final filtered = results.where((r) => idsInCategory.contains(r.id)).toList();
    setState(() { _searchResults = filtered; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Јадења: ${widget.category}'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          SearchBar(hintText: 'Пребарај јадења...', onChanged: _onSearch),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _searchResults.length,
              itemBuilder: (c, i) {
                final meal = _searchResults[i];
                return MealGridItem(
                  meal: meal,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: meal.id)),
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
