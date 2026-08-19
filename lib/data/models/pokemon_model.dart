import '../../domain/entities/pokemon.dart';

class PokemonModel extends Pokemon {
  PokemonModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.hp,
    required super.attack,
    required super.defense,
    required super.types,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    int getStat(String statName) {
      return json['stats'].firstWhere(
        (s) => s['stat']['name'] == statName,
      )['base_stat'];
    }

    List<String> extractTypes = (json['types'] as List)
        .map((t) => t['type']['name'] as String)
        .toList();

    String capitalize(String text) =>
        "${text[0].toUpperCase()}${text.substring(1).toLowerCase()}";

    return PokemonModel(
      id: json['id'],
      name: capitalize(json['name'].toString()),
      imageUrl: json['sprites']['other']['home']['front_default'],
      hp: getStat('hp'),
      attack: getStat('attack'),
      defense: getStat('defense'),
      types: extractTypes,
    );
  }
}
