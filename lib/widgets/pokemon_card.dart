// lib/widgets/pokemon_card.dart
import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart'; 
import 'package:pokedex/widgets/pokemon_detail_view.dart';
import 'package:google_fonts/google_fonts.dart';

const Map<String, Color> typeColors = {
  'normal': Color(0xFFA8A77A),
  'fire': Color(0xFFEE8130),
  'water': Color(0xFF6390F0),
  'grass': Color(0xFF7AC74C),
  'electric': Color(0xFFF7D02C),
  'ice': Color(0xFF96D9D6),
  'fighting': Color(0xFFC22E28),
  'poison': Color(0xFFA33EA1),
  'ground': Color(0xFFE2BF65),
  'flying': Color(0xFFA98FF3),
  'psychic': Color(0xFFF95587),
  'bug': Color(0xFFA6B91A),
  'rock': Color(0xFFB6A136),
  'ghost': Color(0xFF735797),
  'dragon': Color(0xFF6F35FC),
  'steel': Color(0xFFB7B7CE),
  'dark': Color(0xFF705746),
  'fairy': Color(0xFFD685AD),
};

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonCard({super.key, required this.pokemon});

  List<Color> _getCardColors() {
    if (pokemon.types.length >= 2) {
      final color1 = typeColors[pokemon.types.first.toLowerCase()] ?? Colors.grey;
      final color2 = typeColors[pokemon.types[1].toLowerCase()] ?? Colors.grey;
      return [color1, color2];
    } else if (pokemon.types.isNotEmpty) {
      final color = typeColors[pokemon.types.first.toLowerCase()] ?? Colors.grey;
      return [color, color];
    }
    return [Colors.grey, Colors.grey];
  }

  @override
  Widget build(BuildContext context) {
    final cardColors = _getCardColors();

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PokemonDetailPage(pokemonId: pokemon.id),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: cardColors.first.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
          gradient: LinearGradient(
            colors: cardColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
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
              '#${pokemon.id.toString().padLeft(3, '0')}',
              style: GoogleFonts.pixelifySans(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            Text(
              pokemon.name,
              style: GoogleFonts.pixelifySans(
                color: Colors.white,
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