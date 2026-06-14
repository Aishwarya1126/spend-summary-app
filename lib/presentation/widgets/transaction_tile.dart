import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/transaction.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const TransactionTile({super.key, required this.transaction});

  static Color _categoryColor(String category) {
    switch (category) {
      case 'Food': return const Color(0xFFFF6B6B);
      case 'Travel': return const Color(0xFF4ECDC4);
      case 'Shopping': return const Color(0xFFFFBE0B);
      case 'Health': return const Color(0xFF06D6A0);
      case 'Bills': return const Color(0xFF8338EC);
      case 'Entertainment': return const Color(0xFFFF006E);
      case 'Groceries': return const Color(0xFFFB5607);
      case 'Transport': return const Color(0xFF3A86FF);
      case 'Income': return const Color(0xFF06D6A0);
      default: return const Color(0xFF6C63FF);
    }
  }

  static IconData _categoryIcon(String category) {
    switch (category) {
      case 'Food': return Icons.restaurant_rounded;
      case 'Travel': return Icons.flight_rounded;
      case 'Shopping': return Icons.shopping_bag_rounded;
      case 'Health': return Icons.favorite_rounded;
      case 'Bills': return Icons.receipt_long_rounded;
      case 'Entertainment': return Icons.movie_rounded;
      case 'Groceries': return Icons.local_grocery_store_rounded;
      case 'Transport': return Icons.directions_bus_rounded;
      case 'Income': return Icons.account_balance_wallet_rounded;
      default: return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor(transaction.category);
    final formatter = NumberFormat('#,##,###', 'en_IN');
    final dateStr = DateFormat('d MMM').format(transaction.date);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(_categoryIcon(transaction.category), color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${transaction.subtitle} · $dateStr',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${transaction.isDebit ? '-' : '+'}₹${formatter.format(transaction.amount.toInt())}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: transaction.isDebit ? const Color(0xFFFF6B6B) : const Color(0xFF06D6A0),
                ),
              ),
              const SizedBox(height: 3),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  transaction.category,
                  style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
