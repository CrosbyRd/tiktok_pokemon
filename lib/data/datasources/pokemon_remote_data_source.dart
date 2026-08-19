import 'package:dio/dio.dart';

import '../models/pokemon_model.dart';

class PokemonRemoteDataSource {
  final Dio dio;

  PokemonRemoteDataSource({required this.dio});

  Future<List<PokemonModel>> getPokemonList(int offset, int limit) async {
    try {
      final response = await dio.get(
        'https://pokeapi.co/api/v2/pokemon?offset=$offset&limit=$limit',
      );
      final results = response.data['results'] as List;

      List<PokemonModel> pokemons = [];

      for (var result in results) {
        final detailResponse = await dio.get(result['url']);
        pokemons.add(PokemonModel.fromJson(detailResponse.data));
      }

      return pokemons;
    } on DioException catch (e) {
      throw Exception('Error de red: ${e.message}');
    }
  }
}
