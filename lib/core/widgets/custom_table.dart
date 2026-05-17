import 'package:flutter/material.dart';
import 'package:aarfin/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTable extends StatelessWidget {
  final List<String> headers;
  final List<List<Widget>> rows;
  final double minWidth;

  const CustomTable({
    super.key,
    required this.headers,
    required this.rows,
    this.minWidth = 600,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: constraints.maxWidth,
                maxWidth: constraints.maxWidth > minWidth
                    ? constraints.maxWidth
                    : minWidth,
              ),
              child: Table(
                columnWidths: const {
                  // Standard auto width, customizable if needed
                },
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: [
                  // Table Header Row
                  TableRow(
                    decoration: const BoxDecoration(
                      color: Color(0xFFF1F5F9), // Slate 100
                      border: Border(
                        bottom: BorderSide(color: AppTheme.border, width: 1),
                      ),
                    ),
                    children: headers.map((header) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Text(
                          header,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  // Table Data Rows
                  ...rows.asMap().entries.map((entry) {
                    final index = entry.key;
                    final rowData = entry.value;
                    final isLast = index == rows.length - 1;

                    return TableRow(
                      decoration: BoxDecoration(
                        color: index % 2 == 0
                            ? Colors.white
                            : const Color(0xFFF8FAFC), // Alternating soft slate-50
                        border: Border(
                          bottom: BorderSide(
                            color: isLast ? Colors.transparent : AppTheme.border,
                            width: 1,
                          ),
                        ),
                      ),
                      children: rowData.map((cell) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: cell,
                        );
                      }).toList(),
                    );
                  }).toList(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
