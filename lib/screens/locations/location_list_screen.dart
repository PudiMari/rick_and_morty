import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/location_provider.dart';
import 'location_residents_screen.dart'; // <-- VAI DAR ERRO AQUI

class LocationListScreen extends StatefulWidget {
  const LocationListScreen({super.key});

  @override
  State<LocationListScreen> createState() => _LocationListScreenState();
}

class _LocationListScreenState extends State<LocationListScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<LocationProvider>(context, listen: false);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200 &&
          !provider.isLoading) {
        provider.fetchLocations();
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
    final provider = context.watch<LocationProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Locais'),
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(LocationProvider provider) {
    if (provider.isLoading && provider.locations.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null && provider.locations.isEmpty) {
      return Center(
        child: Text('Erro ao carregar: ${provider.errorMessage}'),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: provider.locations.length + (provider.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.locations.length && provider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final location = provider.locations[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            leading: const Icon(Icons.public),
            title: Text(location.name),
            subtitle: Text('Tipo: ${location.type}'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      LocationResidentsScreen(location: location),
                ),
              );
            },
          ),
        );
      },
    );
  }
}