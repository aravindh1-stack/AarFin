import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:aarfin/core/widgets/glass_card.dart';
import 'package:aarfin/core/widgets/custom_button.dart';
import 'package:aarfin/core/widgets/responsive_builder.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _profileFormKey = GlobalKey<FormState>();
  final _securityFormKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _emailController;

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isProfileLoading = false;
  bool _isSecurityLoading = false;

  @override
  void initState() {
    super.initState();
    // Fetch prefilled data from state controller
    final state = Provider.of<AppStateController>(context, listen: false);
    _nameController = TextEditingController(text: state.agencyName);
    _addressController = TextEditingController(text: state.agencyAddress);
    _emailController = TextEditingController(text: state.agencyEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _saveProfile(AppStateController state) async {
    if (_profileFormKey.currentState!.validate()) {
      setState(() => _isProfileLoading = true);
      
      // Simulate API saving
      await Future.delayed(const Duration(milliseconds: 1000));
      
      state.updateAgencyProfile(
        _nameController.text,
        _addressController.text,
        _emailController.text,
      );
      
      if (mounted) {
        setState(() => _isProfileLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Agency profile updated successfully!',
              style: GoogleFonts.inter(),
            ),
            backgroundColor: AppTheme.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _saveSecurity() async {
    if (_securityFormKey.currentState!.validate()) {
      setState(() => _isSecurityLoading = true);
      
      // Simulate API saving
      await Future.delayed(const Duration(milliseconds: 1200));
      
      if (mounted) {
        setState(() => _isSecurityLoading = false);
        _currentPasswordController.clear();
        _newPasswordController.clear();
        _confirmPasswordController.clear();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Administrator credentials updated!',
              style: GoogleFonts.inter(),
            ),
            backgroundColor: AppTheme.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppStateController>(context);
    final isMobile = ResponsiveBuilder.isMobile(context);

    // Setup layouts
    final profileCard = GlassCard(
      padding: const EdgeInsets.all(28),
      child: Form(
        key: _profileFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Agency Profile Settings',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Establish default identity headers, addresses, and contacts displayed on financial cards and PDF exports.',
              style: GoogleFonts.inter(fontSize: 12, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 28),
            
            // Agency name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Agency Name / Franchise Label'),
              validator: (v) => v!.isEmpty ? 'Please enter agency name' : null,
            ),
            const SizedBox(height: 20),
            
            // Address
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(labelText: 'Corporate Address'),
              maxLines: 2,
              validator: (v) => v!.isEmpty ? 'Please enter address' : null,
            ),
            const SizedBox(height: 20),
            
            // Email
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Contact Support Email'),
              validator: (v) {
                if (v!.isEmpty) return 'Please enter support email';
                if (!v.contains('@') || !v.contains('.')) return 'Invalid email layout';
                return null;
              },
            ),
            const SizedBox(height: 32),
            
            CustomButton(
              text: 'Save Profile Changes',
              onPressed: () => _saveProfile(state),
              type: CustomButtonType.secondary,
              isLoading: _isProfileLoading,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );

    final securityCard = GlassCard(
      padding: const EdgeInsets.all(28),
      child: Form(
        key: _securityFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Security & Admin Credentials',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Rotate administrator dashboard passwords. Enable secure passwords containing special indicators.',
              style: GoogleFonts.inter(fontSize: 12, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 28),
            
            // Current password
            TextFormField(
              controller: _currentPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Current Password'),
              validator: (v) => v!.isEmpty ? 'Please enter current password' : null,
            ),
            const SizedBox(height: 20),
            
            // New password
            TextFormField(
              controller: _newPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New Password'),
              validator: (v) {
                if (v!.isEmpty) return 'Please enter new password';
                if (v.length < 6) return 'Password must exceed 5 letters';
                return null;
              },
            ),
            const SizedBox(height: 20),
            
            // Confirm password
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirm New Password'),
              validator: (v) {
                if (v!.isEmpty) return 'Please re-type password';
                if (v != _newPasswordController.text) return 'Passwords do not match';
                return null;
              },
            ),
            const SizedBox(height: 32),
            
            CustomButton(
              text: 'Update Credentials',
              onPressed: _saveSecurity,
              type: CustomButtonType.outlined,
              isLoading: _isSecurityLoading,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Layout builder for responsive dual card styling
          if (isMobile) ...[
            profileCard,
            const SizedBox(height: 24),
            securityCard,
          ] else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: profileCard),
                const SizedBox(width: 24),
                Expanded(child: securityCard),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
