import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/spend_summary_viewmodel.dart';
import '../widgets/category_scroll.dart';
import '../widgets/monthly_spend_card.dart';
import '../widgets/transaction_tile.dart';

class SpendSummaryScreen extends StatefulWidget {
  const SpendSummaryScreen({super.key});

  @override
  State<SpendSummaryScreen> createState() => _SpendSummaryScreenState();
}

class _SpendSummaryScreenState extends State<SpendSummaryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SpendSummaryViewModel>().loadSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Consumer<SpendSummaryViewModel>(
        builder: (context, vm, _) {
          if (vm.state == ViewState.loading || vm.state == ViewState.idle) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
            );
          }

          if (vm.state == ViewState.error) {
            return Center(
              child: Text('Error: ${vm.errorMessage}'),
            );
          }

          final summary = vm.summary!;

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                expandedHeight: 0,
                pinned: true,
                backgroundColor: const Color(0xFFF7F8FC),
                elevation: 0,
                title: const Text(
                  'Spend Summary',
                  style: TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined, color: Color(0xFF1A1A2E)),
                    onPressed: () {},
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: const Color(0xFF6C63FF).withOpacity(0.15),
                      child: const Text('A', style: TextStyle(color: Color(0xFF6C63FF), fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    MonthlySpendCard(
                      totalSpend: summary.totalMonthlySpend,
                      lastMonthSpend: summary.lastMonthSpend,
                      percentChange: summary.percentChange,
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Categories',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                          Text(
                            '${summary.categories.length} types',
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    CategoryScroll(
                      categories: summary.categories,
                      selectedIndex: vm.selectedCategoryIndex,
                      onSelected: (i) {
                        vm.selectCategory(i);
                        vm.setFilterCategory(summary.categories[i].name);
                      },
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Recent Transactions',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => vm.setFilterCategory('All'),
                            child: Text(
                              vm.filterCategory == 'All' ? 'All (${summary.transactions.length})' : 'Show All',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF6C63FF),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final transactions = vm.filteredTransactions;
                    if (index >= transactions.length) return null;
                    return TransactionTile(transaction: transactions[index]);
                  },
                  childCount: vm.filteredTransactions.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),
      floatingActionButton: _AddTransactionFAB(),
    );
  }
}

class _AddTransactionFAB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Add Transaction — Coming Soon!'),
            backgroundColor: const Color(0xFF6C63FF),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      },
      backgroundColor: const Color(0xFF6C63FF),
      elevation: 6,
      icon: const Icon(Icons.add_rounded, color: Colors.white),
      label: const Text(
        'Add',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
