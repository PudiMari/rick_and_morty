import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/character_model.dart';
import '../../core/providers/character_provider.dart';
import '../../core/providers/favorites_provider.dart';
import '../characters/character_detail_screen.dart';

class FavoritesListScreen extends StatelessWidget {
  const FavoritesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = context.watch<FavoritesProvider>();
    final favoriteIds = favoritesProvider.favoriteIds;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personagens Favoritos'),
      ),
      body: _buildBody(context, favoriteIds),
    );
  }

  Widget _buildBody(BuildContext context, List<String> favoriteIds) {
    if (favoriteIds.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Você ainda não favoritou ninguém.',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            Text(
              'Toque no coração na tela de detalhes.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    final characterProvider = context.read<CharacterProvider>();

    return FutureBuilder<List<Character>>(
      future: characterProvider.fetchCharactersByIds(favoriteIds),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
              child: Text('Erro ao carregar favoritos: ${snapshot.error}'));
        }

        final characters = snapshot.data ?? [];

        return ListView.builder(
          itemCount: characters.length,
          itemBuilder: (context, index) {
            final character = characters[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(character.image),
                ),
                title: Text(character.name),
                subtitle: Text('Status: ${character.status}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          CharacterDetailScreen(character: character),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}