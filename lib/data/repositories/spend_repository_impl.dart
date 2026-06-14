import '../../domain/entities/spend_summary.dart';
import '../../domain/repositories/spend_repository.dart';
import '../mock/mock_data.dart';

class SpendRepositoryImpl implements SpendRepository {
  @override
  Future<SpendSummary> getSpendSummary() async {
    await Future.delayed(const Duration(milliseconds: 600));

    final transactions = MockData.transactions;
    final categories = MockData.categories;

    const totalMonthlySpend = 29320.0;
    const lastMonthSpend = 26100.0;
    const percentChange = 12.3;

    return SpendSummary(
      totalMonthlySpend: totalMonthlySpend,
      lastMonthSpend: lastMonthSpend,
      percentChange: percentChange,
      categories: categories,
      transactions: transactions,
    );
  }
}
