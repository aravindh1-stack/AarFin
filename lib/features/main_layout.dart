import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/responsive_builder.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

// Screen Imports
import 'package:aarfin/features/dashboard/views/dashboard_screen.dart';
import 'package:aarfin/features/groups/views/groups_screen.dart';
import 'package:aarfin/features/members/views/members_screen.dart';
import 'package:aarfin/features/payments/views/payments_screen.dart';
import 'package:aarfin/features/auctions/views/auctions_screen.dart';
import 'package:aarfin/features/expenses/views/expenses_screen.dart';
import 'package:aarfin/features/reports/views/reports_screen.dart';
import 'package:aarfin/features/settings/views/settings_screen.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  // Map indexes to Screens
  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return const DashboardScreen();
      case 1:
        return const GroupsScreen();
      case 2:
        return const MembersScreen();
      case 3:
        return const PaymentsScreen();
      case 4:
        return const AuctionsScreen();
      case 5:
        return const ExpensesScreen();
      case 6:
        return const ReportsScreen();
      case 7:
        return const SettingsScreen();
      default:
        return const DashboardScreen();
    }
  }

  // Get Page Title
  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'Dashboard';
      case 1:
        return 'Chit Groups';
      case 2:
        return 'Members Directory';
      case 3:
        return 'Payment Tracking';
      case 4:
        return 'Auction Ledger';
      case 5:
        return 'Expense Manager';
      case 6:
        return 'Financial Reports';
      case 7:
        return 'Agency Settings';
      default:
        return 'Dashboard';
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateController>(context);
    final isMobile = ResponsiveBuilder.isMobile(context);

    return Scaffold(
      drawer: isMobile ? _buildDrawer(context, state) : null,
      body: Row(
        children: [
          // Sidebar (Visible only on Desktop/Tablet)
          if (!isMobile) ...[
            _buildSidebar(context, state),
            const VerticalDivider(width: 1, color: AppTheme.border),
          ],
          
          // Main Body Area
          Expanded(
            child: Column(
              children: [
                // Top Header Bar
                _buildHeader(context, state),
                const Divider(height: 1, color: AppTheme.border),
                
                // Screen content
                Expanded(
                  child: Container(
                    color: AppTheme.background,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                      child: _getScreen(state.selectedMenuIndex),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Header Bar (Desktop & Mobile)
  Widget _buildHeader(BuildContext context, AppStateController state) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (isMobile) ...[
                IconButton(
                  icon: const Icon(Icons.menu, color: AppTheme.textPrimary),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
                const SizedBox(width: 12),
              ],
              Text(
                _getTitle(state.selectedMenuIndex),
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          
          // Topbar actions (Profile & Notifications)
          Row(
            children: [
              // Notification Icon with badge
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined, color: AppTheme.textSecondary),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No new notifications'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppTheme.danger,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 8,
                        minHeight: 8,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              
              // Profile Card
              Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: AppTheme.primary,
                    child: Text(
                      'AD',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (!isMobile) ...[
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Administrator',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          'admin@aarfin.com',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Sidebar Layout (Desktop)
  Widget _buildSidebar(BuildContext context, AppStateController state) {
    return Container(
      width: 250,
      color: const Color(0xFF0F172A), // Dark slate theme for professional Notion/Stripe look
      child: Column(
        children: [
          // Logo Section
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_rounded,
                    color: AppTheme.accent,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'AarFin',
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFF1E293B)),
          
          const SizedBox(height: 20),
          
          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildSidebarItem(context, state, 0, 'Dashboard', Icons.dashboard_outlined),
                _buildSidebarItem(context, state, 1, 'Chit Groups', Icons.group_work_outlined),
                _buildSidebarItem(context, state, 2, 'Members', Icons.people_outline),
                _buildSidebarItem(context, state, 3, 'Payments', Icons.payment_outlined),
                _buildSidebarItem(context, state, 4, 'Auctions', Icons.gavel_outlined),
                _buildSidebarItem(context, state, 5, 'Expenses', Icons.money_off_outlined),
                _buildSidebarItem(context, state, 6, 'Reports', Icons.analytics_outlined),
                _buildSidebarItem(context, state, 7, 'Settings', Icons.settings_outlined),
              ],
            ),
          ),
          
          // Logout Section at Bottom
          const Divider(height: 1, color: Color(0xFF1E293B)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListTile(
              onTap: () => _handleLogout(context, state),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              leading: const Icon(Icons.logout_outlined, color: AppTheme.danger),
              title: Text(
                'Logout',
                style: GoogleFonts.inter(
                  color: AppTheme.danger,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Mobile Drawer Layout
  Widget _buildDrawer(BuildContext context, AppStateController state) {
    return Drawer(
      backgroundColor: const Color(0xFF0F172A),
      child: Column(
        children: [
          // Drawer Header
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF0F172A),
              border: Border(
                bottom: BorderSide(color: Color(0xFF1E293B), width: 1),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_rounded,
                    color: AppTheme.accent,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'AarFin',
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          
          // Drawer Menu items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildSidebarItem(context, state, 0, 'Dashboard', Icons.dashboard_outlined, inDrawer: true),
                _buildSidebarItem(context, state, 1, 'Chit Groups', Icons.group_work_outlined, inDrawer: true),
                _buildSidebarItem(context, state, 2, 'Members', Icons.people_outline, inDrawer: true),
                _buildSidebarItem(context, state, 3, 'Payments', Icons.payment_outlined, inDrawer: true),
                _buildSidebarItem(context, state, 4, 'Auctions', Icons.gavel_outlined, inDrawer: true),
                _buildSidebarItem(context, state, 5, 'Expenses', Icons.money_off_outlined, inDrawer: true),
                _buildSidebarItem(context, state, 6, 'Reports', Icons.analytics_outlined, inDrawer: true),
                _buildSidebarItem(context, state, 7, 'Settings', Icons.settings_outlined, inDrawer: true),
              ],
            ),
          ),
          
          // Drawer Logout
          const Divider(height: 1, color: Color(0xFF1E293B)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListTile(
              onTap: () {
                Navigator.pop(context); // Close Drawer
                _handleLogout(context, state);
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              leading: const Icon(Icons.logout_outlined, color: AppTheme.danger),
              title: Text(
                'Logout',
                style: GoogleFonts.inter(
                  color: AppTheme.danger,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Sidebar List Item
  Widget _buildSidebarItem(
    BuildContext context,
    AppStateController state,
    int index,
    String title,
    IconData icon, {
    bool inDrawer = false,
  }) {
    final isSelected = state.selectedMenuIndex == index;
    final activeColor = AppTheme.accent;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: ListTile(
        onTap: () {
          state.setMenuIndex(index);
          if (inDrawer) {
            Navigator.pop(context); // Close drawer on selection
          }
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        selected: isSelected,
        selectedTileColor: activeColor.withOpacity(0.12),
        leading: Icon(
          icon,
          color: isSelected ? activeColor : Colors.grey.shade400,
          size: 20,
        ),
        title: Text(
          title,
          style: GoogleFonts.inter(
            color: isSelected ? Colors.white : Colors.grey.shade300,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // Logout action
  void _handleLogout(BuildContext context, AppStateController state) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Confirm Logout',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Are you sure you want to log out of AarFin?',
            style: GoogleFonts.inter(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: GoogleFonts.inter(color: AppTheme.textSecondary),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                state.logout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.danger,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                'Logout',
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }
}
