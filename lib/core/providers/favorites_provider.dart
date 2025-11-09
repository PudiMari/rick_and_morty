import 'package:flutter/material.dart';
import '../services/favorites_service.dart';

class FavoritesProvider extends ChangeNotifier {
  final FavoritesService _favoritesService = FavoritesService();

  List<String> _favoriteIds = [];
  List<String> get favoriteIds => _favoriteIds;

  FavoritesProvider() {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    _favoriteIds = await _favoritesService.getFavoriteIds();
    notifyListeners();
  }

  bool isFavorite(String id) {
    return _favoriteIds.contains(id);
  }

  Future<void> toggleFavorite(String id) async {
    if (isFavorite(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }

    await _favoritesService.saveFavoriteIds(_favoriteIds);
    notifyListeners();
  }
}