import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktok_pokemon/presentation/screens/favorites_screen.dart';
import 'package:tiktok_pokemon/presentation/utils/pokemon_color_mapper.dart';

import '../../domain/entities/pokemon.dart';
import '../bloc/pokemon_bloc.dart';

class PokemonFeedScreen extends StatefulWidget {
  const PokemonFeedScreen({super.key});

  @override
  State<PokemonFeedScreen> createState() => _PokemonFeedScreenState();
}

class _PokemonFeedScreenState extends State<PokemonFeedScreen> {
  final Color themeColor = const Color(0xFF5AC24E);

  @override
  void initState() {
    super.initState();
    context.read<PokemonBloc>().add(FetchPokemonsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: BlocBuilder<PokemonBloc, PokemonState>(
          builder: (context, state) {
            if (state.pokemons.isEmpty && state.isLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            return PageView.builder(
              scrollDirection: Axis.vertical,
              itemCount: state.pokemons.length + (state.isLoading ? 1 : 0),
              onPageChanged: (index) {
                if (index == state.pokemons.length - 1) {
                  context.read<PokemonBloc>().add(FetchPokemonsEvent());
                }
              },
              itemBuilder: (context, index) {
                if (index >= state.pokemons.length) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                }

                final pokemon = state.pokemons[index];
                final isFavorite = state.favorites.any(
                  (p) => p.id == pokemon.id,
                );

                final String type1 = pokemon.types.isNotEmpty
                    ? pokemon.types.first
                    : 'normal';
                final Color color1 = PokemonColorMapper.getColorForType(type1);

                final Color color2 = pokemon.types.length > 1
                    ? PokemonColorMapper.getColorForType(pokemon.types[1])
                    : color1;

                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [color1, color2],
                    ),
                  ),
                  child: _buildPokemonProfile(pokemon, isFavorite, context),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildPokemonProfile(
    Pokemon pokemon,
    bool isFavorite,
    BuildContext context,
  ) {
    String types = pokemon.types.join(", ");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FavoritesScreen()),
                  );
                },
                child: const Text(
                  "Mis favoritos",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () {
                  context.read<PokemonBloc>().add(ToggleFavoriteEvent(pokemon));
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pokemon nro ${pokemon.id}",
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              Text(
                pokemon.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              Positioned(
                bottom: 24,
                left: 24,
                right: 24,

                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          _buildStatBadge(
                            "Attack",
                            pokemon.attack.toString(),
                            isSplit: true,
                          ),
                          const SizedBox(width: 16),
                          _buildStatBadge(
                            "Defense",
                            pokemon.defense.toString(),
                            isSplit: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildStatBadge(
                            "HP",
                            pokemon.hp.toString(),
                            isSplit: true,
                          ),
                          const SizedBox(width: 16),
                          _buildStatBadge("Type: $types", "", isSplit: false),
                        ],
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3B3B3B),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Yo te elijo!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SizedBox(
                  height: 350,
                  child: Image.network(pokemon.imageUrl, fit: BoxFit.contain),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatBadge(String label, String value, {required bool isSplit}) {
    return Expanded(
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            if (isSplit)
              Container(
                width: 75,
                decoration: BoxDecoration(
                  color: themeColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(7),
                    bottomLeft: Radius.circular(7),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            Expanded(
              child: Center(
                child: Text(
                  isSplit ? value : label,
                  style: TextStyle(
                    color: isSplit
                        ? Colors.grey.shade600
                        : Colors.grey.shade500,
                    fontWeight: isSplit ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
