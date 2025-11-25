import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CouponCard extends StatelessWidget {
  final String amount;
  final String title;
  final String description;
  final VoidCallback? onApplyPressed;
  final VoidCallback? onReadMorePressed;

  const CouponCard({
    super.key,
    required this.amount,
    required this.title,
    required this.description,
    this.onApplyPressed,
    this.onReadMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 184,
      width: 324,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Color(0xffFDF9F7),
        boxShadow: [
          
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left section with amount + simple perforated edge
          SizedBox(
            width: 80,
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFC16B3E),
                  ),
                ),
                Positioned.fill(
                  child: Row(
                    children: [
                      const Spacer(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          8,
                          (_) => Container(
                            width: 2.5,
                            height: 6,
                            margin: const EdgeInsets.symmetric(vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: RotatedBox(
                    quarterTurns: 3,
                    child: Text(
                      amount,
                      style: GoogleFonts.taiHeritagePro(
                        fontSize: 38,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Right section with content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.lexendDeca(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF4B4E4B),
                        ),
                      ),
                      GestureDetector(
                        onTap: onApplyPressed,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/coupon-bold.svg',
                              height: 16,
                              width: 16,
                              colorFilter: const ColorFilter.mode(
                                Color(0xFF874B2C),
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Apply',
                              style: GoogleFonts.lexendDeca(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF874B2C),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: GoogleFonts.lexendDeca(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: const Color(0xFF7D817D),
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  const Divider(
                    color: Color(0xFFE4E4E4),
                    height: 1,
                    thickness: 1,
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: onReadMorePressed,
                    child: Text(
                      'Read more',
                      style: GoogleFonts.lexendDeca(letterSpacing: .5,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF808080),
                      ),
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
}

