import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/services/poke_api.dart';
import 'package:pokedex/widgets/pokemon_grid.dart';
import 'package:pokedex/widgets/pagination_controls.dart';
import 'package:pokedex/widgets/pokemon_search_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Pokedex',
      debugShowCheckedModeBanner: false,
      home: PokemonListPage(),
    );
  }
}

class PokemonListPage extends StatefulWidget {
  const PokemonListPage({super.key});

  @override
  State<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends State<PokemonListPage> {
  List<Pokemon> _pokemonList = [];
  bool _isLoading = true;
  bool _hasError = false;

  int _currentPage = 0;
  final int _itemsPerPage = 20;
  int _totalPokemonCount = 0;

  @override
  void initState() {
    super.initState();
    _loadPokemon(offset: _currentPage * _itemsPerPage);
  }

  Future<void> _loadPokemon({required int offset}) async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final pokemons = await fetchPokemonList(
        limit: _itemsPerPage,
        offset: _currentPage * _itemsPerPage,
      );
      setState(() {
        _pokemonList = pokemons;
        _isLoading = false;
        _currentPage = offset ~/ _itemsPerPage;
        _totalPokemonCount = 1302;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokedex'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PokemonSearchPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
              ? const Center(
                  child: Text('Error al cargar Pokémon. Intenta de nuevo.'),
                )
              : Column(
                  children: [
                    Expanded(
                      child: PokemonGrid(
                        pokemonList: _pokemonList,
                      ),
                    ),
                    if (_totalPokemonCount > 0)
                      PaginationControls(
                        currentPage: _currentPage,
                        totalPages: (_totalPokemonCount / _itemsPerPage).ceil(),
                        onPageChanged: (pageIndex) {
                          _loadPokemon(offset: pageIndex * _itemsPerPage);
                        },
                      ),
                  ],
                ),
    );
  }
}
