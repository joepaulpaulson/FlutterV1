import 'package:material_ui/material_ui.dart';

class ExpenseItem {
  final String title;
  final double amount;

  const ExpenseItem({required this.title, required this.amount});
}

class ExpenseStore extends ChangeNotifier {
  final List<ExpenseItem> _items = [];

  List<ExpenseItem> get items => List.unmodifiable(_items);

  double get totalSpent => _items.fold(0.0, (sum, item) => sum + item.amount);

  void addExpense(String title, double amount) {
    _items.add(ExpenseItem(title: title, amount: amount));
    notifyListeners();
  }

  void removeExpense(int index) {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    notifyListeners();
  }
}
