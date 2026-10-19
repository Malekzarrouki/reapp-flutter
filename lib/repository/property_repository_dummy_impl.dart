import '../data/property.dart';
import 'property_repository.dart';

class PropertyRepositoryDummyImpl implements PropertyRepository {
  final List<Property> _properties = [
    const Property(
      id: 1,
      type: 'Appartement',
      rooms: 3,
      price: 235000,
      isFavorite: false,
      imagePath: 'assets/images/appartement1.jpg',
    ),
    const Property(
      id: 2,
      type: 'Appartement',
      rooms: 2,
      price: 159000,
      isFavorite: false,
      imagePath: 'assets/images/appartement2.jpg',
    ),
    const Property(
      id: 3,
      type: 'Maison',
      rooms: 5,
      price: 389000,
      isFavorite: false,
      imagePath: 'assets/images/maison1.jpg',
    ),
    const Property(
      id: 4,
      type: 'Maison',
      rooms: 4,
      price: 312500,
      isFavorite: false,
      imagePath: 'assets/images/maison2.jpg',
    ),
    const Property(
      id: 5,
      type: 'Maison',
      rooms: 4,
      price: 278000,
      isFavorite: false,
      imagePath: 'assets/images/maison3.jpg',
    ),
  ];

  @override
  List<Property> get properties => List.unmodifiable(_properties);

  @override
  Property? findById(int id) {
    for (final property in _properties) {
      if (property.id == id) return property;
    }
    return null;
  }

  @override
  void update(Property property) {
    final index = _properties.indexWhere((item) => item.id == property.id);
    if (index == -1) return;
    _properties[index] = property;
  }
}
