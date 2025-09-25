import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/widgets/pokemon_card.dart';

class PokemonGrid extends StatelessWidget {
  final List<Pokemon> pokemonList;

  const PokemonGrid({super.key, required this.pokemonList});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12.0), // Agrega un relleno exterior para evitar que las tarjetas toquen los bordes.
      itemCount: pokemonList.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        childAspectRatio: 0.8, // Ajusta la relación de aspecto para que las tarjetas sean más altas.
        crossAxisSpacing: 10, // Espaciado horizontal entre las tarjetas.
        mainAxisSpacing: 10, // Espaciado vertical entre las tarjetas.
      ),
      itemBuilder: (context, index) {
        final pokemon = pokemonList[index];
        return PokemonCard(pokemon: pokemon);
      },
    );
  }
}