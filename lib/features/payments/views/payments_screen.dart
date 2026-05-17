import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/glass_card.dart';
import 'package:aarfin/core/widgets/custom_button.dart';
import 'package:aarfin/core/widgets/custom_table.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateController>(context);

    // Format currency helper
    String formatCurrency(double value) {
      return '₹${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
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
                'Weekly Payment Tracking',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.success.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.success.withOpacity(0.2)),
                ),
                child: Text(
                  'Collection efficiency: ${(state.totalWeeklyCollection / (state.totalWeeklyCollection + state.totalPendingCollection) * 100).toStringAsFixed(0)}%',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.success,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Filters summary row
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.filter_list_rounded, color: AppTheme.textSecondary),
                    const SizedBox(width: 8),
                    Text(
                      'Showing all current invoices',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Total Invoices: ${state.payments.length}',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Custom Payments Table
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTable(
                    headers: const [
                      'Invoice ID',
                      'Member Name',
                      'Group Scheme',
                      'Week No.',
                      'Billing Amount',
                      'Status',
                      'Actions'
                    ],
                    rows: state.payments.map((payment) {
                      return [
                        Text(
                          payment.id.toUpperCase(),
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: AppTheme.primary.withOpacity(0.1),
                              child: Text(
                                payment.memberName[0],
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              payment.memberName,
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        Text(payment.groupName, style: GoogleFonts.inter()),
                        Text('Week ${payment.weekNumber}', style: GoogleFonts.inter()),
                        Text(
                          formatCurrency(payment.amount),
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        // Status Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: payment.isPaid
                                ? AppTheme.success.withOpacity(0.1)
                                : AppTheme.danger.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            payment.isPaid ? 'Paid' : 'Pending',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: payment.isPaid ? AppTheme.success : AppTheme.danger,
                            ),
                          ),
                        ),
                        // Toggle Action Button
                        CustomButton(
                          text: payment.isPaid ? 'Mark Pending' : 'Mark as Paid',
                          onPressed: () {
                            state.togglePaymentStatus(payment.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Invoice status updated to: ${!payment.isPaid ? "Paid" : "Pending"}',
                                  style: GoogleFonts.inter(),
                                ),
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          type: payment.isPaid
                              ? CustomButtonType.outlined
                              : CustomButtonType.secondary,
                          height: 32,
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
}
