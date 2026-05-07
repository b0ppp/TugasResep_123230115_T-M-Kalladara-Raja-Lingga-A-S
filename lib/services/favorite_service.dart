import 'package:hive/hive.dart';
import '../models/favorite_meal.dart';

class FavoriteService {
  static Box<FavoriteMeal> get _box => Hive.box<FavoriteMeal>('favorites');

  // cek resep
  static bool isFavorite(String idMeal) {
    return _box.values.any((m) => m.idMeal == idMeal);
  }

  // add resep fav
  static Future<void> addFavorite(FavoriteMeal meal) async {
    if (!isFavorite(meal.idMeal)) {
      await _box.add(meal);
    }
  }

  // delete resep by id
  static Future<void> removeFavorite(String idMeal) async {
    dynamic targetKey;
    for (final key in _box.keys) {
      if (_box.get(key)?.idMeal == idMeal) {
        targetKey = key;
        break;
      }
    }
    if (targetKey != null) {
      await _box.delete(targetKey);
    }
  }

  //all resep fav
  static List<FavoriteMeal> getFavorites() {
    return _box.values.toList();
  }
}
