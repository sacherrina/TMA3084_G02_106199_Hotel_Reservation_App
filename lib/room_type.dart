enum RoomPreference {
  single,
  double,
  family,
}

class RoomType {
  final RoomPreference preference;
  final String name;
  final String description;
  final String imageUrl;
  final int price;
  bool isExpanded;

  RoomType({
    required this.preference,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    this.isExpanded = false,
  });
}