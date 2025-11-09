import 'package:flutter/material.dart';
import '../models/location_model.dart';
import '../services/api_service.dart';

class LocationProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Location> _locations = [];
  bool _isLoading = false;
  String? _errorMessage;
  int _currentPage = 1;

  List<Location> get locations => _locations;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  LocationProvider() {
    fetchLocations();
  }

  Future<void> fetchLocations() async {
    if (_isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newLocations = await _apiService.fetchLocations(page: _currentPage);
      _locations.addAll(newLocations);
      _currentPage++;
      _isLoading = false;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }
}