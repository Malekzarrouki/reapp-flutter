import 'package:flutter/foundation.dart';

import '../data/property.dart';
import '../repository/property_repository.dart';

class PropertyPresenter extends ChangeNotifier {
  PropertyPresenter(this._repository);

  final PropertyRepository _repository;
  bool _favoritesOnly = false;

  bool get favoritesOnly => _favoritesOnly;

  List<Property> get properties {
    final all = _repository.properties;
    if (!_favoritesOnly) return all;
    return all.where((property) => property.isFavorite).toList();
  }

  Property? propertyById(int id) => _repository.findById(id);

  void setFavoritesOnly(bool value) {
    if (_favoritesOnly == value) return;
    _favoritesOnly = value;
    notifyListeners();
  }

  void toggleFavorite(Property property) {
    _repository.update(
      property.copyWith(isFavorite: !property.isFavorite),
    );
    notifyListeners();
  }

  void updateProperty({
    required Property property,
    required String type,
    required int rooms,
    required double price,
    String? imagePath,
    bool imageWasChanged = false,
  }) {
    _repository.update(
      property.copyWith(
        type: type,
        rooms: rooms,
        price: price,
        imagePath: imageWasChanged ? imagePath : null,
        clearImage: imageWasChanged && imagePath == null,
      ),
    );
    notifyListeners();
  }
}
