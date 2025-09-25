import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/services/poke_api.dart';
import 'package:pokedex/widgets/pokemon_card.dart';
import 'package:google_fonts/google_fonts.dart';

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
    final query = _searchController.text.toLowerCase().trim();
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
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF212121), // Fondo oscuro
      appBar: AppBar(
        title: Text(
          'Buscar Pokémon',
          style: GoogleFonts.pixelifySans(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFB22222), // Tono rojo Pokedex
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onSubmitted: (_) => _searchPokemon(),
                style: GoogleFonts.vt323(fontSize: 18),
                decoration: InputDecoration(
                  hintText: 'Escribe el nombre o ID del Pokémon...',
                  hintStyle: GoogleFonts.vt323(color: Colors.grey[700]),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search, color: Colors.black),
                    onPressed: _searchPokemon,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator(color: Colors.white))
                  : _hasSearched
                      ? _pokemonResult != null
                          ? Center(
                              child: PokemonCard(pokemon: _pokemonResult!),
                            )
                          : Text(
                              'Pokémon no encontrado.',
                              style: GoogleFonts.vt323(fontSize: 24, color: Colors.white),
                              textAlign: TextAlign.center,
                            )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search, size: 80, color: Colors.grey[600]),
                            const SizedBox(height: 10),
                            Text(
                              'Inicia tu búsqueda',
                              style: GoogleFonts.vt323(fontSize: 24, color: Colors.grey[400]),
                            ),
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }
}