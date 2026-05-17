import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/glass_card.dart';
import 'package:aarfin/core/widgets/custom_button.dart';
import 'package:aarfin/core/widgets/custom_table.dart';
import 'package:aarfin/core/widgets/responsive_builder.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateController>(context);
    final isMobile = ResponsiveBuilder.isMobile(context);

    // Format currency helper
    String formatCurrency(double value) {
      return '₹${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
    }

    // Get color tag for expense category
    Color getCategoryColor(String cat) {
      switch (cat.toLowerCase()) {
        case 'utilities':
          return AppTheme.primary;
        case 'it / saas':
          return AppTheme.accent;
        case 'marketing':
          return AppTheme.warning;
        case 'office pantry':
          return Colors.purple;
        default:
          return AppTheme.textSecondary;
      }
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Subheader controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Agency Running Costs',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              CustomButton(
                text: 'Log Expense Outlay',
                onPressed: () => _showAddExpenseDialog(context, state),
                icon: Icons.money_off_csred_rounded,
                type: CustomButtonType.secondary,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Core metric row
          GlassCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Operational Outlay (MTD)',
                      style: GoogleFonts.inter(fontSize: 12, color: AppTheme.textSecondary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatCurrency(state.expenses.fold(0.0, (sum, e) => sum + e.amount)),
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.danger,
                      ),
                    ),
                  ],
                ),
                Icon(Icons.payment_outlined, size: 36, color: AppTheme.danger.withOpacity(0.5)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Expenses Custom Table
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTable(
                    headers: const ['Expense ID', 'Expense Details', 'Outlay Cost', 'Logging Date', 'Category Label'],
                    rows: state.expenses.map((expense) {
                      return [
                        Text(
                          'EXP-${expense.id.substring(0, 5).toUpperCase()}',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          expense.title,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          formatCurrency(expense.amount),
                          style: GoogleFonts.inter(
                            color: AppTheme.danger,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(expense.date, style: GoogleFonts.inter()),
                        // Category Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: getCategoryColor(expense.category).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: getCategoryColor(expense.category).withOpacity(0.2)),
                          ),
                          child: Text(
                            expense.category,
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: getCategoryColor(expense.category),
                            ),
                          ),
                        ),
                      ];
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Add Expense dialog Form
  void _showAddExpenseDialog(BuildContext context, AppStateController state) {
    final formKey = GlobalKey<FormState>();
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final dateCtrl = TextEditingController(text: DateTime.now().toString().split(' ')[0]);
    String selectedCategory = 'Utilities';

    final List<String> categories = ['Utilities', 'IT / SaaS', 'Marketing', 'Office Pantry', 'General Overhead'];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                'Log New Outlay Expense',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
              ),
              content: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: titleCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Expense Description',
                          hintText: 'e.g. Office broadband invoice',
                        ),
                        validator: (v) => v!.isEmpty ? 'Please enter description' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: amountCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Amount Spent (₹)',
                          hintText: 'e.g. 3500',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v!.isEmpty) return 'Please enter amount';
                          if (double.tryParse(v) == null) return 'Please enter a valid number';
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: dateCtrl,
                        decoration: const InputDecoration(labelText: 'Expense Date (YYYY-MM-DD)'),
                        readOnly: true,
                      ),
                      const SizedBox(height: 16),
                      // Dropdown category
                      DropdownButtonFormField<String>(
                        value: selectedCategory,
                        decoration: const InputDecoration(labelText: 'Category Classification'),
                        items: categories.map((cat) {
                          return DropdownMenuItem<String>(
                            value: cat,
                            child: Text(cat, style: GoogleFonts.inter(fontSize: 14)),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setDialogState(() {
                            selectedCategory = val!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Cancel',
                    style: GoogleFonts.inter(color: AppTheme.textSecondary),
                  ),
                ),
                CustomButton(
                  text: 'Record Expense',
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      final amt = double.parse(amountCtrl.text);
                      state.addExpense(titleCtrl.text, amt, dateCtrl.text, selectedCategory);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Expense logged: ${titleCtrl.text}!'),
                          backgroundColor: AppTheme.success,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  type: CustomButtonType.secondary,
                ),
              ],
            );
          },
        );
      },
    );
  }
}
