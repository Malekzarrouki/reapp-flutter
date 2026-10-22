import 'dart:io';

import 'package:flutter/material.dart';

class PropertyImage extends StatelessWidget {
  const PropertyImage({
    super.key,
    required this.imagePath,
    this.height = 130,
    this.width,
  });

  final String? imagePath;
  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    Widget child;

    if (imagePath == null || imagePath!.isEmpty) {
      child = _placeholder();
    } else if (imagePath!.startsWith('assets/')) {
      child = Image.asset(
        imagePath!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('ERREUR ASSET : $imagePath');
          debugPrint('DETAILS : $error');
          return _placeholder();
        },
      );
    } else {
      child = Image.file(
        File(imagePath!),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('ERREUR FICHIER : $imagePath');
          debugPrint('DETAILS : $error');
          return _placeholder();
        },
      );
    }

    return SizedBox(
      height: height,
      width: width,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: child,
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: const Color(0xFFE5EAF5),
      alignment: Alignment.center,
      child: const Icon(
        Icons.home_work_outlined,
        size: 54,
        color: Color(0xFF66759A),
      ),
    );
  }
}