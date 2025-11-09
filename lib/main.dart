
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rick_and_morty/screens/characters/character_list_screen.dart';
import 'package:rick_and_morty/screens/favorites/favorites_list_screen.dart';
import 'package:rick_and_morty/screens/locations/location_list_screen.dart';
import 'core/providers/character_provider.dart';
import 'core/providers/favorites_provider.dart';
import 'core/providers/location_provider.dart';
import 'screens/home/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharacterProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: MaterialApp(
        title: 'Guia Rick and Morty',
        theme: ThemeData.dark(),
        home: HomeScreen(),
        routes: {
          '/characters': (ctx) => CharacterListScreen(),
          '/locations': (ctx) => LocationListScreen(),
          '/favorites': (ctx) => FavoritesListScreen(),
        },
      ),
    );
  }
}