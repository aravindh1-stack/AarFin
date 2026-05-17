import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/glass_card.dart';
import 'package:aarfin/core/widgets/custom_button.dart';
import 'package:aarfin/core/widgets/custom_table.dart';
import 'package:aarfin/core/widgets/responsive_builder.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class AuctionsScreen extends StatelessWidget {
  const AuctionsScreen({super.key});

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
          // Subheader controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Auction & Bid Ledger',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              CustomButton(
                text: 'Record Auction Win',
                onPressed: () => _showAddAuctionDialog(context, state),
                icon: Icons.gavel_rounded,
                type: CustomButtonType.secondary,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Total commissions card summary
          GlassCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Agency Commissions Earned',
                      style: GoogleFonts.inter(fontSize: 12, color: AppTheme.textSecondary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatCurrency(state.auctions.fold(0.0, (sum, a) => sum + a.commission)),
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.success,
                      ),
                    ),
                  ],
                ),
                Icon(Icons.monetization_on_outlined, size: 36, color: AppTheme.success.withOpacity(0.5)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Auctions Custom Table
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTable(
                    headers: const [
                      'Auction ID',
                      'Group Name',
                      'Week No.',
                      'Bidding Winner',
                      'Auction Bid Price',
                      'Commission Fee',
                      'Dividend Payout'
                    ],
                    rows: state.auctions.map((auction) {
                      final dividendPayout = (auction.auctionAmount - auction.commission);
                      return [
                        Text(
                          'AUC-${auction.id.substring(0, 5).toUpperCase()}',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(auction.groupName, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                        Text('Week ${auction.weekNumber}', style: GoogleFonts.inter()),
                        Row(
                          children: [
                            const Icon(Icons.workspace_premium, color: AppTheme.warning, size: 16),
                            const SizedBox(width: 6),
                            Text(
                              auction.winnerName,
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          formatCurrency(auction.auctionAmount),
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          formatCurrency(auction.commission),
                          style: GoogleFonts.inter(
                            color: AppTheme.success,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          formatCurrency(dividendPayout),
                          style: GoogleFonts.inter(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.bold,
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

  // Record Auction Win wizard Form
  void _showAddAuctionDialog(BuildContext context, AppStateController state) {
    final formKey = GlobalKey<FormState>();
    
    // Default form states
    String selectedGroup = state.groups.isNotEmpty ? state.groups[0].name : 'Super Elite Chit (10L)';
    final weekCtrl = TextEditingController(text: '3');
    final winnerCtrl = TextEditingController();
    final bidCtrl = TextEditingController();
    final commCtrl = TextEditingController(text: '25000');

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                'Record New Bidding Win',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
              ),
              content: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Group Dropdown Selector
                      DropdownButtonFormField<String>(
                        value: selectedGroup,
                        decoration: const InputDecoration(labelText: 'Chit Group Scheme'),
                        items: state.groups.map((g) {
                          return DropdownMenuItem<String>(
                            value: g.name,
                            child: Text(g.name, style: GoogleFonts.inter(fontSize: 14)),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setDialogState(() {
                            selectedGroup = val!;
                            // Adjust commission default based on selected scheme
                            if (val.contains('5L')) {
                              commCtrl.text = '12500';
                            } else if (val.contains('2L')) {
                              commCtrl.text = '5000';
                            } else {
                              commCtrl.text = '25000';
                            }
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: weekCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Week Number',
                          hintText: 'e.g. 3',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) => v!.isEmpty ? 'Please enter week index' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: winnerCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Winning Bidder Name',
                          hintText: 'Enter member full name',
                        ),
                        validator: (v) => v!.isEmpty ? 'Please enter bidder winner name' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: bidCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Winning Auction Amount (₹)',
                          hintText: 'e.g. 210000',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v!.isEmpty) return 'Please enter bid amount';
                          if (double.tryParse(v) == null) return 'Please enter a valid number';
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: commCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Agency Commission Fee (₹)',
                          hintText: 'e.g. 25000',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v!.isEmpty) return 'Please enter commission';
                          if (double.tryParse(v) == null) return 'Please enter a valid number';
                          return null;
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
                  text: 'Record Bid Win',
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      final bidVal = double.parse(bidCtrl.text);
                      final commVal = double.parse(commCtrl.text);
                      final weekVal = int.parse(weekCtrl.text);
                      
                      state.addAuction(selectedGroup, weekVal, winnerCtrl.text, bidVal, commVal);
                      Navigator.pop(context);
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${winnerCtrl.text} won auction for week $weekVal!'),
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
