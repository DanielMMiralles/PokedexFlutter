// lib/models/pokemon_model.dart
class Pokemon {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final String? cryUrl; 
  final String? description; 

  Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    this.cryUrl,
    this.description,
  });

  factory Pokemon.fromListJson(Map<String, dynamic> json) {
    final url = json['url'] as String;
    final id = int.parse(url.split('/').reversed.elementAt(1));

    final imageUrl = 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

    return Pokemon(
      id: id,
      name: json['name'],
      imageUrl: imageUrl,
      types: [],
    );
  }

    factory Pokemon.fromDetailedJson(Map<String, dynamic> json, {String? cryUrl, String? description}) {
    final id = json['id'] as int;
    final name = json['name'] as String;
    final imageUrl = json['sprites']['other']['official-artwork']['front_default'];
    
    final types = (json['types'] as List)
        .map((type) => type['type']['name'].toString())
        .toList();

    return Pokemon(
      id: id,
      name: name,
      imageUrl: imageUrl,
      types: types,
      cryUrl: cryUrl,
      description: description,
    );
  }
}
