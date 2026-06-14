import '../entities/spend_summary.dart';

abstract class SpendRepository {
  Future<SpendSummary> getSpendSummary();
}
