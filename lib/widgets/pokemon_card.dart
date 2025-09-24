// lib/widgets/pokemon_card.dart
import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart'; 
import 'package:pokedex/widgets/pokemon_detail_view.dart';

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon; // La tarjeta ahora requiere un objeto Pokemon

  const PokemonCard({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PokemonDetailPage(pokemonId: pokemon.id),
          ),
        );
      },
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              pokemon.imageUrl,
              height: 100,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 10),
            Text(
              pokemon.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}