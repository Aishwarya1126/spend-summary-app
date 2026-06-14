import '../entities/spend_summary.dart';
import '../repositories/spend_repository.dart';

class GetSpendSummary {
  final SpendRepository repository;

  GetSpendSummary(this.repository);

  Future<SpendSummary> call() => repository.getSpendSummary();
}
