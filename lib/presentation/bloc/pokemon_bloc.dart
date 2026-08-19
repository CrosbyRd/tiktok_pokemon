import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktok_pokemon/domain/usecases/get_pokemon.dart';

import '../../domain/entities/pokemon.dart';

abstract class PokemonEvent {}

class FetchPokemonsEvent extends PokemonEvent {}

class ToggleFavoriteEvent extends PokemonEvent {
  final Pokemon pokemon;
  ToggleFavoriteEvent(this.pokemon);
}

class PokemonState {
  final List<Pokemon> pokemons;
  final List<Pokemon> favorites;
  final bool isLoading;
  final int offset;

  PokemonState({
    this.pokemons = const [],
    this.favorites = const [],
    this.isLoading = false,
    this.offset = 0,
  });

  PokemonState copyWith({
    List<Pokemon>? pokemons,
    List<Pokemon>? favorites,
    bool? isLoading,
    int? offset,
  }) {
    return PokemonState(
      pokemons: pokemons ?? this.pokemons,
      favorites: favorites ?? this.favorites,
      isLoading: isLoading ?? this.isLoading,
      offset: offset ?? this.offset,
    );
  }
}

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  final GetPokemon getPokemonList;
  final int _limit = 5;

  PokemonBloc({required this.getPokemonList}) : super(PokemonState()) {
    on<FetchPokemonsEvent>((event, emit) async {
      if (state.isLoading) return;
      emit(state.copyWith(isLoading: true));

      try {
        final newPokemons = await getPokemonList(state.offset, _limit);
        emit(
          state.copyWith(
            pokemons: List.of(state.pokemons)..addAll(newPokemons),
            offset: state.offset + _limit,
            isLoading: false,
          ),
        );
      } catch (e) {
        emit(state.copyWith(isLoading: false));
      }
    });

    on<ToggleFavoriteEvent>((event, emit) {
      final isFavorite = state.favorites.any((p) => p.id == event.pokemon.id);
      final newFavorites = List<Pokemon>.from(state.favorites);

      if (isFavorite) {
        newFavorites.removeWhere((p) => p.id == event.pokemon.id);
      } else {
        newFavorites.add(event.pokemon);
      }

      emit(state.copyWith(favorites: newFavorites));
    });
  }
}
