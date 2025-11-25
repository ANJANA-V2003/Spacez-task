import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_task/components/success_tick_animation.dart';

Future<void> showBookingSuccessDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SuccessTickAnimation(),
          const SizedBox(height: 12),
          Text(
            'Booking confirmed!',
            style: GoogleFonts.lexendDeca(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF316836),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your stay from 24 Apr - 26 Apr for 8 guests is locked in.'
            'You can view the details in My Bookings.',
            textAlign: TextAlign.center,
            style: GoogleFonts.lexendDeca(
              fontSize: 14,
              color: const Color(0xFF4B4E4B),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Great!',
            style: GoogleFonts.lexendDeca(
              fontWeight: FontWeight.w600,
              color: const Color(0xFFC16B3E),
            ),
          ),
        ),
      ],
    ),
  );
}

