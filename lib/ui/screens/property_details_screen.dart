import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../data/property.dart';
import '../../presentation/property_presenter.dart';
import '../widgets/property_image.dart';

class PropertyDetailsScreen extends StatefulWidget {
  const PropertyDetailsScreen({
    super.key,
    required this.propertyId,
  });

  final int propertyId;

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _roomsController = TextEditingController();
  final _priceController = TextEditingController();
  final _imagePicker = ImagePicker();

  String? _selectedType;
  String? _selectedImagePath;
  bool _imageWasChanged = false;
  bool _controllersInitialized = false;

  @override
  void dispose() {
    _roomsController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _initializeFields(Property property) {
    if (_controllersInitialized) return;
    _selectedType = property.type;
    _roomsController.text = property.rooms.toString();
    _priceController.text = property.price.toStringAsFixed(0);
    _selectedImagePath = property.imagePath;
    _controllersInitialized = true;
  }

  Future<void> _chooseImage() async {
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choisir dans la galerie'),
              onTap: () => Navigator.pop(context, 'gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Prendre une photo'),
              onTap: () => Navigator.pop(context, 'camera'),
            ),
            if (_selectedImagePath != null)
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Retirer la photo'),
                onTap: () => Navigator.pop(context, 'remove'),
              ),
          ],
        ),
      ),
    );

    if (action == null) return;
    if (action == 'remove') {
      setState(() {
        _selectedImagePath = null;
        _imageWasChanged = true;
      });
      return;
    }

    final source =
        action == 'camera' ? ImageSource.camera : ImageSource.gallery;
    try {
      final image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (image != null && mounted) {
        setState(() {
          _selectedImagePath = image.path;
          _imageWasChanged = true;
        });
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Impossible d’accéder à cette source d’image.'),
        ),
      );
    }
  }

  void _save(Property property) {
    if (!_formKey.currentState!.validate()) return;

    final rooms = int.parse(_roomsController.text.trim());
    final price = double.parse(
      _priceController.text.trim().replaceAll(',', '.'),
    );

    context.read<PropertyPresenter>().updateProperty(
          property: property,
          type: _selectedType!,
          rooms: rooms,
          price: price,
          imagePath: _selectedImagePath,
          imageWasChanged: _imageWasChanged,
        );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Les modifications ont été enregistrées.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final presenter = context.watch<PropertyPresenter>();
    final property = presenter.propertyById(widget.propertyId);

    if (property == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Détails du bien')),
        body: const Center(child: Text('Ce bien n’existe plus.')),
      );
    }

    _initializeFields(property);

    return Scaffold(
      appBar: AppBar(
        title: Text('Bien n° ${property.id}'),
        actions: [
          IconButton(
            tooltip: property.isFavorite
                ? 'Retirer des favoris'
                : 'Ajouter aux favoris',
            onPressed: () =>
                context.read<PropertyPresenter>().toggleFavorite(property),
            icon: Icon(
              property.isFavorite ? Icons.star : Icons.star_border,
              color: property.isFavorite ? Colors.amber.shade700 : null,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              GestureDetector(
                onTap: _chooseImage,
                child: Stack(
                  children: [
                    PropertyImage(
                      imagePath: _selectedImagePath,
                      height: 230,
                      width: double.infinity,
                    ),
                    Positioned(
                      right: 12,
                      bottom: 12,
                      child: FilledButton.tonalIcon(
                        onPressed: _chooseImage,
                        icon: const Icon(Icons.camera_alt_outlined),
                        label: const Text('Changer la photo'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Informations du bien',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(labelText: 'Type de bien'),
                items: const [
                  DropdownMenuItem(
                    value: 'Appartement',
                    child: Text('Appartement'),
                  ),
                  DropdownMenuItem(value: 'Maison', child: Text('Maison')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _selectedType = value);
                },
                validator: (value) =>
                    value == null ? 'Choisissez un type.' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _roomsController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de pièces',
                  prefixIcon: Icon(Icons.meeting_room_outlined),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  final rooms = int.tryParse(value?.trim() ?? '');
                  if (rooms == null || rooms < 1) {
                    return 'Entrez un nombre entier supérieur à zéro.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'Prix (€)',
                  prefixIcon: Icon(Icons.euro),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) {
                  final price = double.tryParse(
                    (value ?? '').trim().replaceAll(',', '.'),
                  );
                  if (price == null || !price.isFinite || price < 0) {
                    return 'Entrez un prix valide et positif.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => _save(property),
                icon: const Icon(Icons.save_outlined),
                label: const Text('Enregistrer les modifications'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Annuler'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
