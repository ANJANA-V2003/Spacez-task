import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class BookingOfferSheet extends StatelessWidget {
  final String headerText;
  final String originalPrice;
  final String discountedPrice;
  final String nightsLabel;
  final String stayInfo;
  final Future<void> Function()? onReserve;
  final VoidCallback? onEdit;

  const BookingOfferSheet({
    super.key,
    required this.headerText,
    required this.originalPrice,
    required this.discountedPrice,
    required this.nightsLabel,
    required this.stayInfo,
    this.onReserve,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Material(
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                color: const Color(0xFF316836),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/offer_filled.svg',
                      height: 16,
                      width: 16,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      headerText,
                      style: GoogleFonts.lexendDeca(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 21),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              originalPrice,
                              style: GoogleFonts.baloo2(
                                fontSize: 13,
                                fontWeight: FontWeight.w200,
                                color: const Color(0xFFB82B14),
                                decoration: TextDecoration.lineThrough,
                                decorationColor: const Color(0xFFB82B14),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              discountedPrice,
                              style: GoogleFonts.baloo2(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF4B4E4B),
                              ),
                            ),
                            Text(
                              nightsLabel,
                              style: GoogleFonts.lexendDeca(
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                color: const Color(0xFF7D817D),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              stayInfo,
                              style: GoogleFonts.lexendDeca(
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                                color: const Color(0xFF4B4E4B),
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            const SizedBox(width: 4),
                            GestureDetector(
                              onTap: onEdit,
                              child: SvgPicture.asset(
                                'assets/icons/edit.svg',
                                height: 14,
                                width: 14,
                                colorFilter: const ColorFilter.mode(
                                  Color(0xFF4B4E4B),
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(width: 18),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC16B3E),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      onPressed: () async {
                        await onReserve?.call();
                      },
                      child: Text(
                        'Reserve',
                        style: GoogleFonts.lexendDeca(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

