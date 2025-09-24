// lib/widgets/pokemon_grid.dart
import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/widgets/pokemon_card.dart';

class PokemonGrid extends StatelessWidget {
  final List<Pokemon> pokemonList;

  const PokemonGrid({super.key, required this.pokemonList});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: pokemonList.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Muestra 2 columnas
        childAspectRatio: 1, // La relación de aspecto de cada ítem
      ),
      itemBuilder: (context, index) {
        final pokemon = pokemonList[index];
        return PokemonCard(pokemon: pokemon); // Pasa el objeto Pokémon al Card
      },
    );
  }
}