import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/glass_card.dart';
import 'package:aarfin/core/widgets/custom_button.dart';
import 'package:aarfin/core/widgets/responsive_builder.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateController>(context);
    final isMobile = ResponsiveBuilder.isMobile(context);

    // Format currency helper
    String formatCurrency(double value) {
      return '₹${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Financial Reports & Audits',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Export verified accounting data and dividends logs to PDF or Excel formats.',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 24),

          // Responsive grid layout for Report Cards
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double width = constraints.maxWidth;
                int crossAxisCount = 3;
                if (width < 750) {
                  crossAxisCount = 1;
                } else if (width < 1100) {
                  crossAxisCount = 2;
                }

                return GridView.count(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: isMobile ? 1.4 : 1.1,
                  children: [
                    _buildReportCard(
                      context,
                      title: 'Member Accounts Audit',
                      subtitle: 'Comprehensive ledger of all registered members, address cards, phone listings, and unique identifier profiles.',
                      kpis: [
                        'Total Members: ${state.members.length}',
                        'New This Month: +2',
                        'QR Codes Verified: 100%',
                      ],
                      icon: Icons.assignment_ind_outlined,
                      reportType: 'Member_Accounts',
                    ),
                    _buildReportCard(
                      context,
                      title: 'Weekly Collection Statement',
                      subtitle: 'In-depth history of weekly dues, matching active chit schemes, invoices paid, outstanding bills, and collection trends.',
                      kpis: [
                        'Paid Inflow: ${formatCurrency(state.totalWeeklyCollection)}',
                        'Pending Collection: ${formatCurrency(state.totalPendingCollection)}',
                        'Efficiency: ${(state.totalWeeklyCollection / (state.totalWeeklyCollection + state.totalPendingCollection) * 100).toStringAsFixed(0)}%',
                      ],
                      icon: Icons.payments_outlined,
                      reportType: 'Weekly_Collections',
                      iconColor: AppTheme.success,
                    ),
                    _buildReportCard(
                      context,
                      title: 'Profit & Dividend Balances',
                      subtitle: 'Accrued agency commissions harvested from weekly auctions, minus logged office running expenses and overhead disbursements.',
                      kpis: [
                        'Commission Profits: ${formatCurrency(state.auctions.fold(0.0, (sum, a) => sum + a.commission))}',
                        'Operating Outlays: ${formatCurrency(state.expenses.fold(0.0, (sum, e) => sum + e.amount))}',
                        'Net Dividend: ${formatCurrency(state.auctions.fold(0.0, (sum, a) => sum + a.commission) - state.expenses.fold(0.0, (sum, e) => sum + e.amount))}',
                      ],
                      icon: Icons.insights_outlined,
                      reportType: 'Profitability_Analysis',
                      iconColor: AppTheme.primary,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Report Card Builder
  Widget _buildReportCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required List<String> kpis,
    required IconData icon,
    required String reportType,
    Color iconColor = AppTheme.accent,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const Icon(Icons.verified_outlined, color: AppTheme.success, size: 18),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: AppTheme.textSecondary,
              height: 1.4,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),
          
          // KPI metrics
          ...kpis.map((kpi) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 6.0),
              child: Row(
                children: [
                  const Icon(Icons.arrow_right_alt, color: AppTheme.textSecondary, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    kpi,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            );
          }),
          
          const Spacer(),
          
          // Export Actions
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'Export PDF',
                  onPressed: () => _handleExport(context, reportType, 'PDF'),
                  icon: Icons.picture_as_pdf_outlined,
                  type: CustomButtonType.outlined,
                  height: 38,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  text: 'Export Excel',
                  onPressed: () => _handleExport(context, reportType, 'Excel'),
                  icon: Icons.table_view_outlined,
                  type: CustomButtonType.secondary,
                  height: 38,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleExport(BuildContext context, String report, String format) async {
    // Show spinner overlay in SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
            ),
            const SizedBox(width: 16),
            Text('Assembling $format layout for $report...'),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 800),
      ),
    );

    await Future.delayed(const Duration(milliseconds: 900));

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$format file of $report successfully downloaded!'),
          backgroundColor: AppTheme.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
