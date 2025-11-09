import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/location_model.dart';
import '../../core/models/character_model.dart';
import '../../core/providers/character_provider.dart';
import '../characters/character_detail_screen.dart';

class LocationResidentsScreen extends StatefulWidget {
  final Location location;

  const LocationResidentsScreen({super.key, required this.location});

  @override
  State<LocationResidentsScreen> createState() => _LocationResidentsScreenState();
}

class _LocationResidentsScreenState extends State<LocationResidentsScreen> {
  late Future<List<Character>> _residentsFuture;

  @override
  void initState() {
    super.initState();
    _residentsFuture = _fetchResidents();
  }

  Future<List<Character>> _fetchResidents() async {
    final provider = Provider.of<CharacterProvider>(context, listen: false);

    final List<String> residentIds = [];
    for (String url in widget.location.residents) {
      final id = url.split('/').last;
      if (id.isNotEmpty) {
        residentIds.add(id);
      }
    }

    if (residentIds.isEmpty) {
      return [];
    }

    return provider.fetchCharactersByIds(residentIds);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Residentes de ${widget.location.name}'),
      ),
      body: FutureBuilder<List<Character>>(
        future: _residentsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erro ao carregar residentes: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Este local não possui residentes.'));
          }

          final residents = snapshot.data!;
          return ListView.builder(
            itemCount: residents.length,
            itemBuilder: (context, index) {
              final character = residents[index];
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
        },
      ),
    );
  }
}