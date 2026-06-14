import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/category_summary.dart';

class CategoryScroll extends StatelessWidget {
  final List<CategorySummary> categories;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const CategoryScroll({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onSelected,
  });

  static IconData _iconFor(String key) {
    switch (key) {
      case 'food': return Icons.restaurant_rounded;
      case 'travel': return Icons.flight_rounded;
      case 'shopping': return Icons.shopping_bag_rounded;
      case 'health': return Icons.favorite_rounded;
      case 'bills': return Icons.receipt_long_rounded;
      case 'entertainment': return Icons.movie_rounded;
      case 'groceries': return Icons.local_grocery_store_rounded;
      case 'transport': return Icons.directions_bus_rounded;
      default: return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,##,###', 'en_IN');

    return SizedBox(
      height: 108,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = selectedIndex == index;
          final color = Color(cat.colorValue);

          return GestureDetector(
            onTap: () => onSelected(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? color : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                boxShadow: isSelected
                    ? [BoxShadow(color: color.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _iconFor(cat.iconKey),
                    color: isSelected ? Colors.white : color,
                    size: 24,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    cat.name,
                    style: TextStyle(
                      color: isSelected ? Colors.white : color,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '₹${formatter.format(cat.amount.toInt())}',
                    style: TextStyle(
                      color: isSelected ? Colors.white70 : color.withOpacity(0.8),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
