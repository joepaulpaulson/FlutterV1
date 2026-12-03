// lib/input_demo.dart
import 'package:material_ui/material_ui.dart';

class ExpenseInputForm extends StatefulWidget {
  final void Function(String title, double amount, String category) onSubmit;

  const ExpenseInputForm({super.key, required this.onSubmit});

  @override
  State<ExpenseInputForm> createState() => _ExpenseInputFormState();
}

class _ExpenseInputFormState extends State<ExpenseInputForm> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _categoryController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  void _handleSave() {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());
    final category = _categoryController.text.trim();
    if (title.isEmpty || amount == null || amount <= 0 || category.isEmpty) {
      setState(
        () => _errorText = 'Enter a title, positive amount, and category.',
      );
      return;
    }
    setState(() => _errorText = null);
    widget.onSubmit(title, amount, category);
    _titleController.clear();
    _amountController.clear();
    _categoryController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(labelText: 'Expense title'),
        ),
        TextField(
          controller: _amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Amount',
            errorText: _errorText,
          ),
        ),
        TextField(
          controller: _categoryController,
          decoration: const InputDecoration(
            labelText: 'Category',
            hintText: 'e.g. Food or Travel',
          ),
        ),
        ElevatedButton(
          onPressed: _handleSave,
          child: const Text('Add Expense'),
        ),
      ],
    );
  }
}
