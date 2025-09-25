// lib/widgets/pagination_controls.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      color: const Color(0xFF212121), // Fondo oscuro
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Botón "Anterior"
          _buildButton(
            context,
            icon: Icons.arrow_back_ios,
            onPressed: currentPage > 0
                ? () => onPageChanged(currentPage - 1)
                : null,
          ),

          const SizedBox(width: 15),

          // Indicador de la página actual
          Text(
            'Página ${currentPage + 1} de $totalPages',
            style: GoogleFonts.pixelifySans(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 15),

          // Botón "Siguiente"
          _buildButton(
            context,
            icon: Icons.arrow_forward_ios,
            onPressed: currentPage < totalPages - 1
                ? () => onPageChanged(currentPage + 1)
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context, {
    required IconData icon,
    VoidCallback? onPressed,
  }) {
    final bool isEnabled = onPressed != null;
    return Container(
      decoration: BoxDecoration(
        color: isEnabled ? const Color(0xFFB22222) : Colors.grey.withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: const Color(0xFFB22222).withOpacity(0.4),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ]
            : null,
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: isEnabled ? Colors.white : Colors.white70,
        ),
        onPressed: onPressed,
      ),
    );
  }
}