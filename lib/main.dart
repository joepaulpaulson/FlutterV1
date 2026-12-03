// lib/main.dart
import 'package:material_ui/material_ui.dart';
import 'package:pocket_tracker/layout_demo.dart';

void main() => runApp(const PocketTrackerApp());

class PocketTrackerApp extends StatelessWidget {
  const PocketTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: BalanceCard());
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
  double _balance = 120.0;

  void _addTen() {
    setState(() {
      _balance += 10.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pocket Expense Tracker')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const HeaderBanner(),
            Text('Budget Left: \$${_balance.toStringAsFixed(2)}'),
            ElevatedButton(onPressed: _addTen, child: const Text('Add \$10')),
            const ExpenseSummaryList(),
          ],
        ),
      ),
    );
  }
}
