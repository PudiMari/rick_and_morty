import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';
import '../models/location_model.dart';

class ApiService {
  final String _baseUrl = 'https://rickandmortyapi.com/api';

  Future<List<Character>> fetchCharacters({int page = 1}) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/character/?page=$page'));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        List<dynamic> results = data['results'];
        return results.map((json) => Character.fromJson(json)).toList();
      } else {
        throw Exception('Falha ao carregar os personagens');
      }
    } catch (e) {
      throw Exception('Erro de conexão: ${e.toString()}');
    }
  }

  Future<List<Location>> fetchLocations({int page = 1}) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/location/?page=$page'));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        List<dynamic> results = data['results'];
        return results.map((json) => Location.fromJson(json)).toList();
      } else {
        throw Exception('Falha ao carregar os locais');
      }
    } catch (e) {
      throw Exception('Erro de conexão: ${e.toString()}');
    }
  }

  Future<List<Character>> fetchCharactersByIds(List<String> ids) async {
    final String idsString = ids.join(',');

    try {
      final response = await http.get(Uri.parse('$_baseUrl/character/$idsString'));

      if (response.statusCode == 200) {
        dynamic data = jsonDecode(response.body);

        if (data is List) {
          // Múltiplos personagens
          return data.map((json) => Character.fromJson(json)).toList();
        } else if (data is Map<String, dynamic>) {
          // Apenas um personagem
          return [Character.fromJson(data)];
        } else {
          return [];
        }
      } else {
        throw Exception('Falha ao carregar os personagens por ID');
      }
    } catch (e) {
      throw Exception('Erro de conexão: ${e.toString()}');
    }
  }
}