import 'package:flutter/material.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart';

/// Widget específico para filtros de categoría
/// 
/// Responsabilidad única: Mostrar chips de filtrado por categoría
/// con selección múltiple y estado visual claro.
class CategoryFilterWidget extends StatelessWidget {
  final List<ProductModel> products;
  final String? selectedCategory;
  final ValueChanged<String?> onCategoryChanged;

  const CategoryFilterWidget({
    super.key,
    required this.products,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final categories = <String>{for (final p in products) p.category};
    
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _CategoryFilterChip(
          label: 'Todas',
          selected: selectedCategory == null,
          onTap: () => onCategoryChanged(null),
        ),
        ...categories.map(
          (category) => _CategoryFilterChip(
            label: category,
            selected: selectedCategory == category,
            onTap: () => onCategoryChanged(category),
          ),
        ),
      ],
    );
  }
}

/// Chip individual para filtro de categoría
class _CategoryFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
      color: selected
        ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.15)
        : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? Theme.of(context).colorScheme.primary
                : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}