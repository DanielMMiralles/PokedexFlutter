// lib/widgets/pagination_controls.dart
import 'package:flutter/material.dart';

class PaginationControls extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const PaginationControls({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Botón "Anterior"
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: currentPage > 0
              ? () => onPageChanged(currentPage - 1)
              : null, // Deshabilitado si estamos en la primera página
        ),

        // Indicador de la página actual
        Text(
          'Página ${currentPage + 1} de $totalPages',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Botón "Siguiente"
        IconButton(
          icon: const Icon(Icons.arrow_forward_ios),
          onPressed: currentPage < totalPages - 1
              ? () => onPageChanged(currentPage + 1)
              : null, // Deshabilitado si estamos en la última página
        ),
      ],
    );
  }
}