import '../data/property.dart';

abstract class PropertyRepository {
  List<Property> get properties;

  Property? findById(int id);

  void update(Property property);
}
