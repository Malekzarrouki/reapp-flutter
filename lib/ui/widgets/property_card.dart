import 'package:flutter/material.dart';

import '../../data/property.dart';
import 'property_image.dart';

class PropertyCard extends StatelessWidget {
  const PropertyCard({
    super.key,
    required this.property,
    required this.onTap,
    required this.onFavoriteTap,
  });

  final Property property;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  String get formattedPrice {
    final rounded = property.price.round().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < rounded.length; i++) {
      buffer.write(rounded[i]);
      final remaining = rounded.length - i - 1;
      if (remaining > 0 && remaining % 3 == 0) buffer.write(' ');
    }
    return '${buffer.toString()} €';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PropertyImage(
                imagePath: property.imagePath,
                height: 118,
                width: 112,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Bien n° ${property.id}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        IconButton(
                          tooltip: property.isFavorite
                              ? 'Retirer des favoris'
                              : 'Ajouter aux favoris',
                          onPressed: onFavoriteTap,
                          icon: Icon(
                            property.isFavorite
                                ? Icons.star
                                : Icons.star_border,
                            color: property.isFavorite
                                ? Colors.amber.shade700
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    Text('${property.type} · ${property.rooms} pièces'),
                    const SizedBox(height: 8),
                    Text(
                      formattedPrice,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Appuyer pour voir les détails',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
