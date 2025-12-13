import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../model/meal_summary.dart' show MealSummary;
import '../service/favorites_repository.dart';

class MealGridItem extends StatefulWidget {
  final MealSummary meal;
  final VoidCallback onTap;

  const MealGridItem({
    super.key,
    required this.meal,
    required this.onTap,
  });

  @override
  State<MealGridItem> createState() => _MealGridItemState();
}

class _MealGridItemState extends State<MealGridItem> {
  final FavoritesRepository _favoritesRepo = FavoritesRepository();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Column(
              children: [
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: CachedNetworkImage(
                    imageUrl: widget.meal.thumb,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    widget.meal.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            // Favorite icon
            Positioned(
              top: 8,
              right: 8,
              child: StreamBuilder<bool>(
                stream: _favoritesRepo.isFavorite(widget.meal.id),
                builder: (context, snapshot) {
                  final isFav = snapshot.data ?? false;

                  return IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () async {
                      if (isFav) {
                        await _favoritesRepo.removeFavorite(widget.meal.id);
                      } else {
                        await _favoritesRepo.addFavorite(widget.meal);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
