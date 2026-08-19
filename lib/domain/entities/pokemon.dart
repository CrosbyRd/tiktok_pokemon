class Pokemon {
  final int id;
  final String name;
  final String imageUrl;
  final int hp;
  final int attack;
  final int defense;
  final List<String> types;

  Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.hp,
    required this.attack,
    required this.defense,
    required this.types,
  });
}
