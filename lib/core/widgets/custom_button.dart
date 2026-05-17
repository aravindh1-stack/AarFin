import 'package:flutter/material.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

enum CustomButtonType { primary, secondary, outlined }

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final CustomButtonType type;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final double height;
  final double borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = CustomButtonType.primary,
    this.icon,
    this.isLoading = false,
    this.width,
    this.height = 46.0,
    this.borderRadius = 12.0,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Compute colors based on type and hover state
    Color baseColor;
    Color textColor;
    BorderSide borderSide = BorderSide.none;

    switch (widget.type) {
      case CustomButtonType.primary:
        baseColor = widget.onPressed == null
            ? AppTheme.primary.withOpacity(0.5)
            : (_isHovered ? AppTheme.primary.withRed(40) : AppTheme.primary);
        textColor = Colors.white;
        break;
      case CustomButtonType.secondary:
        baseColor = widget.onPressed == null
            ? AppTheme.accent.withOpacity(0.5)
            : (_isHovered ? AppTheme.accent.withGreen(160) : AppTheme.accent);
        textColor = Colors.white;
        break;
      case CustomButtonType.outlined:
        baseColor = _isHovered
            ? AppTheme.primary.withOpacity(0.05)
            : Colors.transparent;
        textColor = widget.onPressed == null
            ? AppTheme.textSecondary
            : AppTheme.primary;
        borderSide = BorderSide(
          color: widget.onPressed == null
              ? AppTheme.border
              : AppTheme.primary,
          width: 1.5,
        );
        break;
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: widget.onPressed == null || widget.isLoading
          ? SystemMouseCursors.basic
          : SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: widget.width,
        height: widget.height,
        child: ElevatedButton(
          onPressed: widget.isLoading ? null : widget.onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: baseColor,
            elevation: _isHovered && widget.onPressed != null && widget.type != CustomButtonType.outlined ? 4 : 0,
            shadowColor: AppTheme.primary.withOpacity(0.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              side: borderSide,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20),
          ),
          child: widget.isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      widget.type == CustomButtonType.outlined
                          ? AppTheme.primary
                          : Colors.white,
                    ),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(
                        widget.icon,
                        size: 18,
                        color: textColor,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      widget.text,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
