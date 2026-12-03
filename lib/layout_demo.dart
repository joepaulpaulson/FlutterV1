// lib/layout_demo.dart
import 'package:material_ui/material_ui.dart';

class ExpenseSummaryTile extends StatelessWidget {
  final String title;
  final double amount;

  const ExpenseSummaryTile({
    super.key,
    required this.title,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.teal.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recent Item'),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(title), Text('-\$${amount.toStringAsFixed(2)}')],
            ),
          ],
        ),
      ),
    );
  }
}

class ExpenseSummaryList extends StatelessWidget {
  const ExpenseSummaryList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExpenseSummaryTile(title: 'Coffee', amount: 4.50),
        ExpenseSummaryTile(title: 'Transport', amount: 12.00),
        ExpenseSummaryTile(title: 'Shopping', amount: 35.75),
      ],
    );
  }
}
