import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/models/meal.dart';

var favoritesProvider =
    StateNotifierProvider<FavoritesListNotifier, List<Meal>>(
      (ref) => FavoritesListNotifier(),
    );

class FavoritesListNotifier extends StateNotifier<List<Meal>> {
  FavoritesListNotifier() : super([]);

  bool toggleFavorite(Meal meal) {
    if (state.contains(meal)) {
      state = List.of(state..remove(meal));

      return false;
    } else {
      state = List.of(state..add(meal));

      return true;
    }
  }
}
