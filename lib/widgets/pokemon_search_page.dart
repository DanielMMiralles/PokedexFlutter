import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/services/poke_api.dart';
import 'package:pokedex/widgets/pokemon_card.dart';

class PokemonSearchPage extends StatefulWidget {
  const PokemonSearchPage({super.key});

  @override
  State<PokemonSearchPage> createState() => _PokemonSearchPageState();
}

class _PokemonSearchPageState extends State<PokemonSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  Pokemon? _pokemonResult;
  bool _isLoading = false;
  bool _hasSearched = false;

  Future<void> _searchPokemon() async {
    final query = _searchController.text;
    if (query.isEmpty) return;

    setState(() {
      _isLoading = true;
      _hasSearched = true;
      _pokemonResult = null;
    });

    try {
      final pokemon = await searchPokemonByName(query);
      setState(() {
        _pokemonResult = pokemon;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar Pokémon'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Escribe el nombre del Pokémon...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _searchPokemon,
                ),
              ),
              onSubmitted: (_) => _searchPokemon(),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _hasSearched
                    ? _pokemonResult != null
                        ? PokemonCard(pokemon: _pokemonResult!)
                        : const Text(
                            'Pokémon no encontrado.',
                            style: TextStyle(fontSize: 18),
                          )
                    : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}