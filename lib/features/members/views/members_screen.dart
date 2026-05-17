import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/glass_card.dart';
import 'package:aarfin/core/widgets/custom_button.dart';
import 'package:aarfin/core/widgets/custom_table.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class MembersScreen extends StatefulWidget {
  const MembersScreen({super.key});

  @override
  State<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateController>(context);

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
                'Members Directory',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              CustomButton(
                text: 'Register Member',
                onPressed: () => _showAddMemberDialog(context, state),
                icon: Icons.add,
                type: CustomButtonType.secondary,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Search Bar Card
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppTheme.textSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) {
                      state.searchMembers(val);
                    },
                    decoration: InputDecoration(
                      hintText: 'Search members by Name, ID, or Phone...',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      fillColor: Colors.transparent,
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                state.searchMembers('');
                              },
                            )
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Members Table
          Expanded(
            child: state.members.isEmpty
                ? _buildEmptyState()
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomTable(
                          headers: const ['Member ID', 'Full Name', 'Phone Number', 'Address', 'QR Code', 'Actions'],
                          rows: state.members.map((member) {
                            return [
                              Text(
                                member.memberId,
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 14,
                                    backgroundColor: AppTheme.primary.withOpacity(0.1),
                                    child: Text(
                                      member.name[0],
                                      style: GoogleFonts.inter(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    member.name,
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                              Text(member.phone, style: GoogleFonts.inter()),
                              Text(
                                member.address,
                                style: GoogleFonts.inter(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              // QR Code Action trigger
                              IconButton(
                                icon: const Icon(Icons.qr_code_2, color: AppTheme.accent),
                                onPressed: () => _showQrDialog(context, member),
                                tooltip: 'View QR Code',
                              ),
                              // Edit / Action Row
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined, color: AppTheme.textSecondary, size: 20),
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Member profile editing is locked in this demo.'),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                  ),
                                ],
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_outline_rounded, size: 72, color: AppTheme.textSecondary.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text(
            'No members found',
            style: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try widening your search terms or register a new member above.',
            style: GoogleFonts.inter(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  // QR dialog
  void _showQrDialog(BuildContext context, member) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Member ID Card',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                member.name,
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              Text(
                member.memberId,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              // Beautiful QR Placeholder
              Container(
                width: 180,
                height: 180,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.border, width: 2),
                  boxShadow: AppTheme.glassShadow,
                ),
                child: CustomPaint(
                  painter: QrPainter(),
                  child: Center(
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Scan this QR code to quickly record weekly payments or confirm auction status.',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            Center(
              child: CustomButton(
                text: 'Dismiss',
                onPressed: () => Navigator.pop(context),
                type: CustomButtonType.outlined,
              ),
            ),
          ],
        );
      },
    );
  }

  // Register Member popup
  void _showAddMemberDialog(BuildContext context, AppStateController state) {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final addrCtrl = TextEditingController();
    final idCtrl = TextEditingController(text: 'MB-${(state.members.length + 1).toString().padLeft(3, '0')}');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Register New Member',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          ),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: idCtrl,
                    decoration: const InputDecoration(labelText: 'Member ID (Auto Generated)'),
                    readOnly: true,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Enter member first and last name',
                    ),
                    validator: (v) => v!.isEmpty ? 'Please enter name' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: phoneCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      hintText: 'e.g. +91 98765 43210',
                    ),
                    validator: (v) => v!.isEmpty ? 'Please enter phone number' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: addrCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Residential Address',
                      hintText: 'Enter complete home address',
                    ),
                    maxLines: 2,
                    validator: (v) => v!.isEmpty ? 'Please enter address' : null,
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
              text: 'Save Member',
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  state.addMember(nameCtrl.text, phoneCtrl.text, addrCtrl.text, idCtrl.text);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${nameCtrl.text} registered successfully!'),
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
  }
}

// Custom Painter for Premium QR Grid representation
class QrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.textPrimary
      ..strokeWidth = 2.0
      ..style = PaintingStyle.fill;

    // Corner alignment boxes (standard QR code anchors)
    final double anchorSize = 40.0;
    
    // Top Left Anchor
    canvas.drawRect(Rect.fromLTWH(0, 0, anchorSize, anchorSize), paint..color = AppTheme.textPrimary);
    canvas.drawRect(Rect.fromLTWH(4, 4, anchorSize - 8, anchorSize - 8), paint..color = Colors.white);
    canvas.drawRect(Rect.fromLTWH(8, 8, anchorSize - 16, anchorSize - 16), paint..color = AppTheme.textPrimary);

    // Top Right Anchor
    canvas.drawRect(Rect.fromLTWH(size.width - anchorSize, 0, anchorSize, anchorSize), paint..color = AppTheme.textPrimary);
    canvas.drawRect(Rect.fromLTWH(size.width - anchorSize + 4, 4, anchorSize - 8, anchorSize - 8), paint..color = Colors.white);
    canvas.drawRect(Rect.fromLTWH(size.width - anchorSize + 8, 8, anchorSize - 16, anchorSize - 16), paint..color = AppTheme.textPrimary);

    // Bottom Left Anchor
    canvas.drawRect(Rect.fromLTWH(0, size.height - anchorSize, anchorSize, anchorSize), paint..color = AppTheme.textPrimary);
    canvas.drawRect(Rect.fromLTWH(4, size.height - anchorSize + 4, anchorSize - 8, anchorSize - 8), paint..color = Colors.white);
    canvas.drawRect(Rect.fromLTWH(8, size.height - anchorSize + 8, anchorSize - 16, anchorSize - 16), paint..color = AppTheme.textPrimary);

    // Draw dummy bits pattern (squares)
    paint.color = AppTheme.textPrimary.withOpacity(0.85);
    final bitWidth = 8.0;
    final spacing = 4.0;
    
    for (double x = 48; x < size.width - 48; x += bitWidth + spacing) {
      for (double y = 12; y < size.height - 12; y += bitWidth + spacing) {
        // Pseudo random matrix generator logic (simple modular math)
        if ((x + y).toInt() % 3 == 0 || (x * y).toInt() % 7 == 0) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(Rect.fromLTWH(x, y, bitWidth, bitWidth), const Radius.circular(1.5)),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
