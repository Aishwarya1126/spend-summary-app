import 'category_summary.dart';
import 'transaction.dart';

class SpendSummary {
  final double totalMonthlySpend;
  final double lastMonthSpend;
  final double percentChange;
  final List<CategorySummary> categories;
  final List<Transaction> transactions;

  const SpendSummary({
    required this.totalMonthlySpend,
    required this.lastMonthSpend,
    required this.percentChange,
    required this.categories,
    required this.transactions,
  });
}
