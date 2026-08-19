import '../entities/pokemon.dart';
import '../repositories/pokemon_repository.dart';

class GetPokemon {
  final PokemonRepository repository;

  GetPokemon(this.repository);

  Future<List<Pokemon>> call(int offset, int limit) {
    return repository.getPokemon(offset, limit);
  }
}
