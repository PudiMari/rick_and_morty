import 'package:flutter/material.dart';
import '../models/character_model.dart';
import '../services/api_service.dart';

class CharacterProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Character> _characters = [];
  bool _isLoading = false;
  String? _errorMessage;
  int _currentPage = 1;

  List<Character> get characters => _characters;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  CharacterProvider() {
    fetchCharacters();
  }

  // Ação: Buscar personagens
  Future<void> fetchCharacters() async {
    if (_isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newCharacters = await _apiService.fetchCharacters(page: _currentPage);
      _characters.addAll(newCharacters);
      _currentPage++;
      _isLoading = false;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<List<Character>> fetchCharactersByIds(List<String> ids) async {
    return await _apiService.fetchCharactersByIds(ids);
  }
}