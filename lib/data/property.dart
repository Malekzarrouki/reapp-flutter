class Property {
  const Property({
    required this.id,
    required this.type,
    required this.rooms,
    required this.price,
    required this.isFavorite,
    this.imagePath,
  });

  final int id;
  final String type;
  final int rooms;
  final double price;
  final bool isFavorite;
  final String? imagePath;

  Property copyWith({
    String? type,
    int? rooms,
    double? price,
    bool? isFavorite,
    String? imagePath,
    bool clearImage = false,
  }) {
    return Property(
      id: id,
      type: type ?? this.type,
      rooms: rooms ?? this.rooms,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
      imagePath: clearImage ? null : (imagePath ?? this.imagePath),
    );
  }
}
