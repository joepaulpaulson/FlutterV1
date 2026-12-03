// lib/main.dart
import 'package:material_ui/material_ui.dart';
import 'package:pocket_tracker/expense_store.dart';
import 'package:pocket_tracker/layout_demo.dart';

void main() => runApp(const PocketTrackerApp());

class PocketTrackerApp extends StatelessWidget {
  const PocketTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: BalanceCard(),
    );
  }
}

class HeaderBanner extends StatelessWidget {
  const HeaderBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Monthly Allowance');
  }
}

class BalanceCard extends StatefulWidget {
  const BalanceCard({super.key});

  @override
  State<BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<BalanceCard> {
  final ExpenseStore _store = ExpenseStore();
  double _allowance = 120.0;

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  void _addTen() {
    setState(() {
      _allowance += 10.0;
    });
  }

  void _openAddExpense() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddExpensePage(store: _store),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pocket Expense Tracker')),
      body: ListenableBuilder(
        listenable: _store,
        builder: (context, _) {
          final budgetLeft = _allowance - _store.totalSpent;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HeaderBanner(),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Budget Left: \$${budgetLeft.toStringAsFixed(2)}',
                          ),
                          Text(
                            'Total Spent: \$${_store.totalSpent.toStringAsFixed(2)}',
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: _addTen,
                        child: const Text('Add \$10'),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _store.items.length,
                  itemBuilder: (context, index) {
                    final item = _store.items[index];
                    return Row(
                      children: [
                        Expanded(
                          child: ExpenseSummaryTile(
                            title: item.title,
                            amount: item.amount,
                          ),
                        ),
                        IconButton(
                          onPressed: () => _store.removeExpense(index),
                          icon: const Icon(Icons.delete),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddExpensePage extends StatefulWidget {
  final ExpenseStore store;

  const AddExpensePage({super.key, required this.store});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _handleSave() {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());
    if (title.isEmpty || amount == null || amount <= 0) {
      setState(() {
        _errorText = 'Enter a title and a positive amount.';
      });
      return;
    }
    widget.store.addExpense(title, amount);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Expense title'),
            ),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Amount',
                errorText: _errorText,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _handleSave,
                  child: const Text('Add Expense'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
