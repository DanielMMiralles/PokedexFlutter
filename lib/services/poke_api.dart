// lib/services/poke_api.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pokedex/models/pokemon_model.dart';
import 'package:logger/logger.dart';

final logger = Logger();

Future<Pokemon?> searchPokemonByName(String name) async {
  final lowercaseName = name.toLowerCase(); 
  final url = Uri.https(
    'pokeapi.co',
    '/api/v2/pokemon/$lowercaseName',
  );

  try {
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
      // Use the correct fromDetailedJson constructor
      return Pokemon.fromDetailedJson(jsonResponse); 
    } else if (response.statusCode == 404) {
      logger.d('Pokémon no encontrado: $name');
      return null;
    } else {
      throw Exception('Error en la búsqueda por nombre: ${response.statusCode}');
    }
  } catch (e) {
    logger.e('Error al buscar el Pokémon $name: $e');
    return null;
  }
}

Future<List<Pokemon>> fetchPokemonListWithDetails({int limit = 20, int offset = 0}) async {
  final url = Uri.https(
    'pokeapi.co',
    '/api/v2/pokemon',
    {
      'limit': limit.toString(),
      'offset': offset.toString(),
    },
  );

  final response = await http.get(url);
  
  if (response.statusCode == 200) {
    final jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
    final pokemonList = jsonResponse['results'] as List<dynamic>;

    // Concurrencia: buscamos los detalles de todos los Pokémon en paralelo
    final detailsFutures = pokemonList.map((item) {
      final url = item['url'] as String;
      final id = int.parse(url.split('/').reversed.elementAt(1));
      return fetchPokemonDetails(id);
    });

    return await Future.wait(detailsFutures);
  } else {
    throw Exception('Error al cargar la lista de Pokémon: ${response.statusCode}');
  }
}

Future<List<Pokemon>> fetchPokemonList({int limit = 20, int offset = 0}) async {
  final url = Uri.https(
    'pokeapi.co',
    '/api/v2/pokemon',
    {
      'limit': limit.toString(),
      'offset': offset.toString(),
    },
  );

  final response = await http.get(url);
  
  if (response.statusCode == 200) {
    final jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
    final pokemonList = jsonResponse['results'] as List<dynamic>;

    final List<Pokemon> list = pokemonList.map((item) {
      // Correctly use the fromListJson constructor here
      return Pokemon.fromListJson(item as Map<String, dynamic>);
    }).toList();

    return list;
  } else {
    throw Exception('Error al cargar la lista de Pokémon: ${response.statusCode}');
  }
}

Future<Pokemon> fetchPokemonDetails(int pokemonId) async {
  final detailUrl = Uri.https('pokeapi.co', '/api/v2/pokemon/$pokemonId');
  final detailResponse = await http.get(detailUrl);
  if (detailResponse.statusCode != 200) {
    throw Exception('Error al cargar detalles: ${detailResponse.statusCode}');
  }
  final detailJson = jsonDecode(detailResponse.body) as Map<String, dynamic>;

  final speciesUrl = Uri.https('pokeapi.co', '/api/v2/pokemon-species/$pokemonId');
  final speciesResponse = await http.get(speciesUrl);
  if (speciesResponse.statusCode != 200) {
    throw Exception('Error al cargar la especie: ${speciesResponse.statusCode}');
  }
  final speciesJson = jsonDecode(speciesResponse.body) as Map<String, dynamic>;

  String description = 'Sin descripción.';
  final flavorTextEntries = speciesJson['flavor_text_entries'] as List;
  if (flavorTextEntries.isNotEmpty) {
    final spanishEntry = flavorTextEntries.firstWhere(
      (entry) => entry['language']['name'] == 'es',
      orElse: () => null,
    );
    description = spanishEntry != null ? spanishEntry['flavor_text'].replaceAll('\n', ' ') : 'Sin descripción en español.';
  }

  final cryUrl = 'https://play.pokemonshowdown.com/audio/cries/${detailJson['name']}.mp3';

  // Use the new fromDetailedJson constructor
  final pokemon = Pokemon.fromDetailedJson(
    detailJson,
    cryUrl: cryUrl,
    description: description,
  );

  return pokemon;
}

Future<List<Pokemon>?> fetchPokemonListByType(String typeName) async {
  final url = Uri.https('pokeapi.co', '/api/v2/type/$typeName');

  try {
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
      final pokemonEntries = jsonResponse['pokemon'] as List;

      final List<Pokemon> pokemonList = pokemonEntries.map((entry) {
        final pokemonData = entry['pokemon'] as Map<String, dynamic>;
        // Usamos fromListJson ya que la respuesta tiene el mismo formato
        return Pokemon.fromListJson(pokemonData);
      }).toList();

      return pokemonList;
    } else {
      logger.e('Error al cargar la lista por tipo: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    logger.e('Error al hacer la petición para el tipo $typeName: $e');
    return null;
  }
}