import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pokedex/models/pokemon_model.dart';
import 'package:logger/logger.dart';

final logger = Logger();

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

    // Mapeamos la lista de JSON a una lista de objetos Pokemon
    final List<Pokemon> list = pokemonList.map((item) {
      return Pokemon.fromListJson(item as Map<String, dynamic>);
    }).toList();

    return list;
  } else {
    throw Exception('Error al cargar la lista de Pokémon: ${response.statusCode}');
  }
}

Future<Pokemon> fetchPokemonDetails(int pokemonId) async {
  // Petición al endpoint de "pokemon" para los detalles básicos (ej. imagen, tipos)
  final detailUrl = Uri.https('pokeapi.co', '/api/v2/pokemon/$pokemonId');
  final detailResponse = await http.get(detailUrl);
  if (detailResponse.statusCode != 200) {
    throw Exception('Error al cargar detalles: ${detailResponse.statusCode}');
  }
  final detailJson = jsonDecode(detailResponse.body) as Map<String, dynamic>;

  // Petición al endpoint de "pokemon-species" para la descripción y la URL del grito
  final speciesUrl = Uri.https('pokeapi.co', '/api/v2/pokemon-species/$pokemonId');
  final speciesResponse = await http.get(speciesUrl);
  if (speciesResponse.statusCode != 200) {
    throw Exception('Error al cargar la especie: ${speciesResponse.statusCode}');
  }
  final speciesJson = jsonDecode(speciesResponse.body) as Map<String, dynamic>;

  // Extraer la descripción
  String description = 'Sin descripción.';
  final flavorTextEntries = speciesJson['flavor_text_entries'] as List;
  if (flavorTextEntries.isNotEmpty) {
    final spanishEntry = flavorTextEntries.firstWhere(
      (entry) => entry['language']['name'] == 'es',
      orElse: () => null,
    );
    description = spanishEntry != null ? spanishEntry['flavor_text'].replaceAll('\n', ' ') : 'Sin descripción en español.';
  }

  // Obtener la URL del grito
  final cryUrl = 'https://play.pokemonshowdown.com/audio/cries/${detailJson['name']}.mp3';

  // Construir y retornar el objeto Pokemon con todos los detalles
  final pokemon = Pokemon(
    id: pokemonId,
    name: detailJson['name'],
    imageUrl: detailJson['sprites']['other']['official-artwork']['front_default'],
    types: (detailJson['types'] as List).map((t) => t['type']['name'].toString()).toList(),
    cryUrl: cryUrl,
    description: description,
  );

  return pokemon;
}