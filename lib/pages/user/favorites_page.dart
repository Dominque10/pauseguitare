import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<Map<String, dynamic>> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  // Charger les favoris depuis SharedPreferences
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> raw = prefs.getStringList('favorites') ?? [];
    setState(() {
      _favorites = raw
          .map((e) => jsonDecode(e) as Map<String, dynamic>)
          .toList();
    });
  }

  // Supprimer un favori
  Future<void> _removeFavorite(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> raw = prefs.getStringList('favorites') ?? [];
    raw.removeAt(index);
    await prefs.setStringList('favorites', raw);
    setState(() {
      _favorites.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_favorites.isEmpty) {
      return const Center(
        child: Text('Aucun favori pour le moment.'),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: _favorites.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final fav = _favorites[index];
        return ListTile(
          leading: const Icon(Icons.music_note),
          title: Text(
            fav['artiste'] ?? 'Artiste inconnu',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            '${fav['date'] ?? ''}\n'
            '${fav['heureDebut'] ?? ''} – ${fav['heureFin'] ?? ''}',
          ),
          isThreeLine: true,
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            onPressed: () => _removeFavorite(index),
            tooltip: 'Supprimer ce favori',
          ),
        );
      },
    );
  }
}