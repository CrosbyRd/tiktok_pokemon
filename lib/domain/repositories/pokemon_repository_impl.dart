import 'package:tiktok_pokemon/data/datasources/pokemon_remote_data_source.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource remoteDataSource;

  PokemonRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Pokemon>> getPokemon(int offset, int limit) async {
    return await remoteDataSource.getPokemonList(offset, limit);
  }
}
