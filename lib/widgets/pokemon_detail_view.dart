// lib/widgets/pokemon_detail_page.dart
import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/services/poke_api.dart';
import 'package:audioplayers/audioplayers.dart'; // Necesitas esta dependencia para el audio

class PokemonDetailPage extends StatefulWidget {
  final int pokemonId;

  const PokemonDetailPage({
    super.key,
    required this.pokemonId,
  });

  @override
  State<PokemonDetailPage> createState() => _PokemonDetailPageState();
}

class _PokemonDetailPageState extends State<PokemonDetailPage> {
  Pokemon? _pokemon;
  bool _isLoading = true;
  final audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    try {
      final details = await fetchPokemonDetails(widget.pokemonId);
      setState(() {
        _pokemon = details;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      // Considera mostrar un mensaje de error
    }
  }

  void _playCry() async {
    if (_pokemon?.cryUrl != null) {
      await audioPlayer.play(UrlSource(_pokemon!.cryUrl!));
    }
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isLoading ? 'Cargando...' : _pokemon!.name),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Column(
                children: [
                  Image.network(
                    _pokemon!.imageUrl,
                    height: 200,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Nombre: ${_pokemon!.name}',
                    style: const TextStyle(fontSize: 24),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Tipos: ${_pokemon!.types.join(', ')}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Descripción: ${_pokemon!.description}',
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _playCry,
                    icon: const Icon(Icons.volume_up),
                    label: const Text('Escuchar grito'),
                  ),
                ],
              ),
            ),
    );
  }
}