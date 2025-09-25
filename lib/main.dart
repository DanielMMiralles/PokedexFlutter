import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/services/poke_api.dart';
import 'package:pokedex/widgets/pokemon_grid.dart';
import 'package:pokedex/widgets/pagination_controls.dart';
import 'package:pokedex/widgets/pokemon_search_page.dart';
import 'package:pokedex/widgets/type_buttons.dart';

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
  // Variables de estado
  List<Pokemon> _pokemonList = [];
  bool _isLoading = true;
  bool _hasError = false;
  
  String? _selectedType;
  int _currentPage = 0;
  final int _itemsPerPage = 20;
  int _totalPokemonCount = 1302;
  
  @override
  void initState() {
    super.initState();
    _loadPokemonList();
  }

  Future<void> _loadPokemonList() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      if (_selectedType != null) {
        // Obtenemos la lista de URLs por tipo, luego los detalles de los primeros 20.
        final typePokemons = (await fetchPokemonListByType(_selectedType!))!;
        final paginatedPokemons = typePokemons.sublist(
          _currentPage * _itemsPerPage, 
          (_currentPage * _itemsPerPage + _itemsPerPage).clamp(0, typePokemons.length)
        );
        
        final detailsFutures = paginatedPokemons.map((p) => fetchPokemonDetails(p.id));
        _pokemonList = await Future.wait(detailsFutures);
        _totalPokemonCount = typePokemons.length;

      } else {
        // Usamos el nuevo servicio para obtener la lista con detalles completos.
        _pokemonList = await fetchPokemonListWithDetails(
            limit: _itemsPerPage, offset: _currentPage * _itemsPerPage);
        _totalPokemonCount = 1302; 
      }
    } catch (e) {
      _hasError = true;
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onTypeSelected(String? type) {
    setState(() {
      _selectedType = type;
      _currentPage = 0; // Reinicia a la primera página
    });
    _loadPokemonList();
  }
  
  void _onPageChanged(int pageIndex) {
    setState(() {
      _currentPage = pageIndex;
    });
    _loadPokemonList();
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
                    TypeFilterButtons(onTypeSelected: _onTypeSelected),
                    const Divider(),
                    Expanded(
                      child: PokemonGrid(
                        pokemonList: _pokemonList,
                      ),
                    ),
                    if (_totalPokemonCount > _itemsPerPage)
                      PaginationControls(
                        currentPage: _currentPage,
                        totalPages: (_totalPokemonCount / _itemsPerPage).ceil(),
                        onPageChanged: _onPageChanged,
                      ),
                  ],
                ),
    );
  }
}