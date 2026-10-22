import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../presentation/property_presenter.dart';
import '../widgets/property_card.dart';
import 'property_details_screen.dart';

class PropertyListScreen extends StatelessWidget {
  const PropertyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final presenter = context.watch<PropertyPresenter>();
    final properties = presenter.properties;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agence immobilière'),
        actions: [
          IconButton(
            tooltip: presenter.favoritesOnly
                ? 'Afficher tous les biens'
                : 'Afficher uniquement les favoris',
            onPressed: () => context
                .read<PropertyPresenter>()
                .setFavoritesOnly(!presenter.favoritesOnly),
            icon: Icon(
              presenter.favoritesOnly ? Icons.star : Icons.star_border,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                presenter.favoritesOnly
                    ? 'Mes biens favoris'
                    : 'Tous les biens',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text('${properties.length} bien(s)'),
              const SizedBox(height: 12),
              Expanded(
                child: properties.isEmpty
                    ? const Center(
                        child: Text('Aucun bien à afficher.'),
                      )
                    : ListView.builder(
                        itemCount: properties.length,
                        itemBuilder: (context, index) {
                          final property = properties[index];
                          return PropertyCard(
                            key: ValueKey(property.id),
                            property: property,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => PropertyDetailsScreen(
                                    propertyId: property.id,
                                  ),
                                ),
                              );
                            },
                            onFavoriteTap: () => context
                                .read<PropertyPresenter>()
                                .toggleFavorite(property),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
