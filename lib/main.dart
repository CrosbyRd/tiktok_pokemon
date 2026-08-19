import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:tiktok_pokemon/domain/repositories/pokemon_repository_impl.dart';

import 'data/datasources/pokemon_remote_data_source.dart';
import 'domain/usecases/get_pokemon.dart';
import 'presentation/bloc/pokemon_bloc.dart';
import 'presentation/screens/pokemon_screen.dart';

void main() {
  final dio = Dio();

  final remoteDataSource = PokemonRemoteDataSource(dio: dio);
  final repository = PokemonRepositoryImpl(remoteDataSource: remoteDataSource);
  final getPokemonUseCase = GetPokemon(repository);

  runApp(PokemonApp(getPokemonUseCase: getPokemonUseCase));
}

class PokemonApp extends StatelessWidget {
  final GetPokemon getPokemonUseCase;

  const PokemonApp({super.key, required this.getPokemonUseCase});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PokemonBloc(getPokemonList: getPokemonUseCase),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,

        home: PokemonFeedScreen(),
      ),
    );
  }
}
