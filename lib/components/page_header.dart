import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class PageHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final double height;
  final double width;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;

  const PageHeader({
    super.key,
    required this.title,
    this.onBackPressed,
    this.height = 68,
    this.width = 393,
    this.textColor = const Color(0xFF4B4E4B),
    this.fontSize = 22,
    this.fontWeight = FontWeight.w600,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Row(
          children: [
            GestureDetector(
              onTap: onBackPressed ??
                  () {
                    print('Back button clicked');
                  },
              child: SvgPicture.asset(
                'assets/icons/back.svg',
                height: 24,
                width: 24,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: GoogleFonts.lexendDeca(
                fontSize: fontSize,
                fontWeight: fontWeight,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

