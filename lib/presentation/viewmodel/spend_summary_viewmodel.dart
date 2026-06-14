import 'package:flutter/foundation.dart';
import '../../domain/entities/spend_summary.dart';
import '../../domain/usecases/get_spend_summary.dart';

enum ViewState { idle, loading, loaded, error }

class SpendSummaryViewModel extends ChangeNotifier {
  final GetSpendSummary _getSpendSummary;

  SpendSummaryViewModel(this._getSpendSummary);

  ViewState _state = ViewState.idle;
  SpendSummary? _summary;
  String _errorMessage = '';
  int _selectedCategoryIndex = 0;
  String _filterCategory = 'All';

  ViewState get state => _state;
  SpendSummary? get summary => _summary;
  String get errorMessage => _errorMessage;
  int get selectedCategoryIndex => _selectedCategoryIndex;
  String get filterCategory => _filterCategory;

  List get filteredTransactions {
    if (_summary == null) return [];
    if (_filterCategory == 'All') return _summary!.transactions;
    return _summary!.transactions
        .where((t) => t.category == _filterCategory)
        .toList();
  }

  Future<void> loadSummary() async {
    _state = ViewState.loading;
    notifyListeners();

    try {
      _summary = await _getSpendSummary();
      _state = ViewState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = ViewState.error;
    }
    notifyListeners();
  }

  void selectCategory(int index) {
    _selectedCategoryIndex = index;
    notifyListeners();
  }

  void setFilterCategory(String category) {
    _filterCategory = category;
    notifyListeners();
  }
}
