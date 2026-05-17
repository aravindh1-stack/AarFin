import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/glass_card.dart';
import 'package:aarfin/core/widgets/custom_table.dart';
import 'package:aarfin/core/widgets/responsive_builder.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateController>(context);
    final size = MediaQuery.of(context).size;
    final isMobile = ResponsiveBuilder.isMobile(context);

    // Format currency helper
    String formatCurrency(double value) {
      return '₹${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting & Agency Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back, Admin!',
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    state.agencyName,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 14, color: AppTheme.accent),
                    const SizedBox(width: 8),
                    Text(
                      'Live Session',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 1. KPI Cards Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final cardWidth = isMobile
                  ? constraints.maxWidth
                  : (constraints.maxWidth - (3 * 16)) / 4;

              final kpiCards = [
                _buildKpiCard(
                  title: 'Total Groups',
                  value: state.totalGroupsCount.toString(),
                  subtitle: 'Active Chit Schemes',
                  icon: Icons.group_work_rounded,
                  iconColor: AppTheme.primary,
                  cardWidth: cardWidth,
                ),
                _buildKpiCard(
                  title: 'Total Members',
                  value: state.totalMembersCount.toString(),
                  subtitle: 'Registered Accounts',
                  icon: Icons.people_rounded,
                  iconColor: AppTheme.accent,
                  cardWidth: cardWidth,
                ),
                _buildKpiCard(
                  title: 'Weekly Collection',
                  value: formatCurrency(state.totalWeeklyCollection),
                  subtitle: 'Total Collected Dues',
                  icon: Icons.account_balance_wallet_rounded,
                  iconColor: AppTheme.success,
                  cardWidth: cardWidth,
                ),
                _buildKpiCard(
                  title: 'Pending Amount',
                  value: formatCurrency(state.totalPendingCollection),
                  subtitle: 'Awaiting Weekly Payments',
                  icon: Icons.hourglass_empty_rounded,
                  iconColor: AppTheme.danger,
                  cardWidth: cardWidth,
                ),
              ];

              if (isMobile) {
                return Column(
                  children: kpiCards
                      .map((card) => Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: card,
                          ))
                      .toList(),
                );
              }

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: kpiCards,
              );
            },
          ),
          const SizedBox(height: 24),

          // 2. Charts Section (Responsive Row/Column)
          if (isMobile) ...[
            _buildWeeklyCollectionGraph(formatCurrency),
            const SizedBox(height: 24),
            _buildPaymentStatusChart(state, formatCurrency),
          ] else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: _buildWeeklyCollectionGraph(formatCurrency),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 2,
                  child: _buildPaymentStatusChart(state, formatCurrency),
                ),
              ],
            ),
          ],
          const SizedBox(height: 24),

          // 3. Recent Activity Table
          Text(
            'Recent Transaction Activity',
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildRecentActivityTable(state, formatCurrency),
        ],
      ),
    );
  }

  // Helper KPI Card Builder
  Widget _buildKpiCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required double cardWidth,
  }) {
    return GlassCard(
      width: cardWidth,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // Weekly Collection Line Chart Widget
  Widget _buildWeeklyCollectionGraph(String Function(double) formatter) {
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collection Trends',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  Text(
                    'Weekly revenue analysis for the last 6 weeks',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              const Icon(Icons.trending_up, color: AppTheme.success),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 250,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 22,
                      getTitlesWidget: (value, meta) {
                        const weeks = ['W1', 'W2', 'W3', 'W4', 'W5', 'W6'];
                        if (value.toInt() >= 0 && value.toInt() < weeks.length) {
                          return Text(
                            weeks[value.toInt()],
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 45,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${(value / 1000).toStringAsFixed(0)}k',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 5,
                minY: 0,
                maxY: 30000,
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 8000),
                      FlSpot(1, 15000),
                      FlSpot(2, 12000),
                      FlSpot(3, 25000),
                      FlSpot(4, 21000),
                      FlSpot(5, 28000),
                    ],
                    isCurved: true,
                    color: AppTheme.primary,
                    barWidth: 4,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppTheme.primary.withOpacity(0.08),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Payment Status Pie Chart Widget
  Widget _buildPaymentStatusChart(AppStateController state, String Function(double) formatter) {
    final paid = state.totalWeeklyCollection;
    final pending = state.totalPendingCollection;
    final total = paid + pending;
    
    final paidPercentage = total == 0 ? 0.0 : (paid / total) * 100;
    final pendingPercentage = total == 0 ? 0.0 : (pending / total) * 100;

    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Collection Ratio',
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          Text(
            'Comparing paid vs pending invoices',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: total == 0
                ? const Center(child: Text('No payments tracked yet'))
                : PieChart(
                    PieChartData(
                      sectionsSpace: 4,
                      centerSpaceRadius: 40,
                      sections: [
                        PieChartSectionData(
                          color: AppTheme.success,
                          value: paid,
                          title: '${paidPercentage.toStringAsFixed(0)}%',
                          radius: 45,
                          titleStyle: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        PieChartSectionData(
                          color: AppTheme.danger,
                          value: pending,
                          title: '${pendingPercentage.toStringAsFixed(0)}%',
                          radius: 45,
                          titleStyle: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem('Paid (${formatter(paid)})', AppTheme.success),
              const SizedBox(width: 24),
              _buildLegendItem('Pending (${formatter(pending)})', AppTheme.danger),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String title, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  // Recent Transaction Activity Table
  Widget _buildRecentActivityTable(AppStateController state, String Function(double) formatter) {
    final payments = state.payments.take(4).toList(); // Show top 4 items

    return CustomTable(
      headers: const ['Member ID', 'Member Name', 'Chit Group', 'Week', 'Amount', 'Status'],
      rows: payments.map((p) {
        return [
          Text(
            p.memberId,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          Text(
            p.memberName,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          Text(p.groupName, style: GoogleFonts.inter()),
          Text('Week ${p.weekNumber}', style: GoogleFonts.inter()),
          Text(
            formatter(p.amount),
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: p.isPaid
                  ? AppTheme.success.withOpacity(0.1)
                  : AppTheme.warning.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              p.isPaid ? 'Paid' : 'Pending',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: p.isPaid ? AppTheme.success : AppTheme.warning,
              ),
            ),
          ),
        ];
      }).toList(),
    );
  }
}
