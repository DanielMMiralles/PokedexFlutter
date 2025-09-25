import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Map<String, Color> typeColors = {
  'normal': Color(0xFFA8A77A),
  'fire': Color(0xFFEE8130),
  'water': Color(0xFF6390F0),
  'grass': Color(0xFF7AC74C),
  'electric': Color(0xFFF7D02C),
  'ice': Color(0xFF96D9D6),
  'fighting': Color(0xFFC22E28),
  'poison': Color(0xFFA33EA1),
  'ground': Color(0xFFE2BF65),
  'flying': Color(0xFFA98FF3),
  'psychic': Color(0xFFF95587),
  'bug': Color(0xFFA6B91A),
  'rock': Color(0xFFB6A136),
  'ghost': Color(0xFF735797),
  'dragon': Color(0xFF6F35FC),
  'steel': Color(0xFFB7B7CE),
  'dark': Color(0xFF705746),
  'fairy': Color(0xFFD685AD),
};

class TypeFilterButtons extends StatefulWidget {
  final Function(String?) onTypeSelected;

  const TypeFilterButtons({super.key, required this.onTypeSelected});

  @override
  State<TypeFilterButtons> createState() => _TypeFilterButtonsState();
}

class _TypeFilterButtonsState extends State<TypeFilterButtons> {
  String? _selectedType;
  final List<String> _pokemonTypes = [
    'normal',
    'fighting',
    'flying',
    'poison',
    'ground',
    'rock',
    'bug',
    'ghost',
    'steel',
    'fire',
    'water',
    'grass',
    'electric',
    'psychic',
    'ice',
    'dragon',
    'dark',
    'fairy',
  ];
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Botón principal de colapso
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: const Color(0xFF333333),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filtrar por Tipo',
                  style: GoogleFonts.pixelifySans(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                AnimatedRotation(
                  turns: _isExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: const Icon(Icons.arrow_drop_down, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        // La lista de botones que se muestra si está expandida
        if (_isExpanded)
          Container(
            color: const Color(0xFF212121),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 8.0,
              ),
              child: Row(
                children: [
                  // Botón para restablecer el filtro
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: FilterChip(
                      label: Text(
                        'Todos',
                        style: GoogleFonts.pixelifySans(
                          color: _selectedType == null
                              ? Colors.white
                              : Colors.black,
                          fontWeight: _selectedType == null
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      selected: _selectedType == null,
                      backgroundColor: Colors.grey.withOpacity(0.5),
                      selectedColor: const Color(
                        0xFFB22222,
                      ), // Color de acento para el botón "Todos"
                      onSelected: (bool selected) {
                        if (selected) {
                          setState(() {
                            _selectedType = null;
                          });
                          widget.onTypeSelected(null);
                        }
                      },
                    ),
                  ),
                  // Mapea y muestra el resto de los botones de tipo
                  ..._pokemonTypes.map((type) {
                    final isSelected = _selectedType == type;
                    final typeColor = typeColors[type] ?? Colors.grey;

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: FilterChip(
                        label: Text(
                          type,
                          style: GoogleFonts.pixelifySans(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        selected: isSelected,
                        backgroundColor: typeColor.withOpacity(0.5),
                        selectedColor: typeColor,
                        onSelected: (bool selected) {
                          setState(() {
                            _selectedType = selected ? type : null;
                          });
                          widget.onTypeSelected(_selectedType);
                        },
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
