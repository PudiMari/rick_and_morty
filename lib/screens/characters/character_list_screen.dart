import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/character_provider.dart';
import 'character_detail_screen.dart';

class CharacterListScreen extends StatefulWidget {
  const CharacterListScreen({super.key});

  @override
  State<CharacterListScreen> createState() => _CharacterListScreenState();
}

class _CharacterListScreenState extends State<CharacterListScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CharacterProvider>(context, listen: false);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200 &&
          !provider.isLoading) {
        provider.fetchCharacters();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CharacterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personagens'),
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(CharacterProvider provider) {
    if (provider.isLoading && provider.characters.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null && provider.characters.isEmpty) {
      return Center(
        child: Text('Erro ao carregar: ${provider.errorMessage}'),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: provider.characters.length + (provider.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.characters.length && provider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final character = provider.characters[index];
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
                  builder: (context) => CharacterDetailScreen(character: character),
                ),
              );
            },
          ),
        );
      },
    );
  }
}