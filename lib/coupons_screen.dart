import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_task/components/booking_offer_sheet.dart';
import 'package:spacez_task/components/coupon_card.dart';
import 'package:spacez_task/components/custom_app_bar.dart';
import 'package:spacez_task/components/page_header.dart';

class CouponsScreen extends StatefulWidget {
  const CouponsScreen({super.key});

  @override
  State<CouponsScreen> createState() => _CouponsScreenState();
}

class SuccessTickAnimation extends StatefulWidget {
  const SuccessTickAnimation({super.key});

  @override
  State<SuccessTickAnimation> createState() => _SuccessTickAnimationState();
}

class _SuccessTickAnimationState extends State<SuccessTickAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _scaleAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        width: 64,
        height: 64,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF316836),
        ),
        child: const Icon(
          Icons.check_rounded,
          color: Colors.white,
          size: 36,
        ),
      ),
    );
  }
}
class _CouponsScreenState extends State<CouponsScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _hasTriggeredAtBottom = false;
  bool _isSheetVisible = false;

  // Sample coupon data - replace with your actual data source
  static const List<Map<String, String>> coupons = [
    {
      'amount': '₹6,900',
      'title': 'LONGSTAY',
      'description':
          '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
    },
    {
      'amount': '₹6,900',
      'title': 'LONGSTAY',
      'description':
          '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
    },
  ];

  static const List<Map<String, String>> paymentOffers = [
    {
      'amount': '₹6,900',
      'title': 'LONGSTAY',
      'description':
          '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
    },
    {
      'amount': '₹6,900',
      'title': 'LONGSTAY',
      'description':
          '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 16 &&
        !_hasTriggeredAtBottom &&
        !_isSheetVisible) {
      _hasTriggeredAtBottom = true;
      _showBookingSheet();
    } else if (position.pixels < position.maxScrollExtent - 120) {
      _hasTriggeredAtBottom = false;
    }
  }

  Future<void> _showBookingSheet() async {
    _isSheetVisible = true;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => BookingOfferSheet(
        headerText: 'Book now & Unlock exclusive rewards!',
        originalPrice: '₹19,500',
        discountedPrice: '₹16,000 ',
        nightsLabel: 'for 2 nights',
        stayInfo: '24 Apr - 26 Apr | 8 guests',
        onReserve: () async {
          Navigator.of(context).pop();
          await _showSuccessDialog();
        },
      ),
    );
    _isSheetVisible = false;
  }

  Future<void> _showSuccessDialog() async {
    await showDialog<void>(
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
              'Your stay from 24 Apr - 26 Apr for 8 guests is locked in. '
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

  @override
  Widget build(BuildContext context) {
    final totalItems = 1 + coupons.length + 1 + paymentOffers.length;
    final paymentHeadingIndex = 1 + coupons.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(),
      body: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: totalItems,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const PageHeader(title: 'Coupons');
          }

          if (index == paymentHeadingIndex) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Text(
                'Payment offers:',
                style: GoogleFonts.lexendDeca(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF4B4E4B),
                ),
              ),
            );
          }

          if (index < paymentHeadingIndex) {
            final coupon = coupons[index - 1];
            return CouponCard(
              amount: coupon['amount']!,
              title: coupon['title']!,
              description: coupon['description']!,
              onApplyPressed: () {
                print('Apply pressed for ${coupon['title']}');
              },
              onReadMorePressed: () {
                print('Read more pressed for ${coupon['title']}');
              },
            );
          }

          final paymentIndex = index - paymentHeadingIndex - 1;
          final payment = paymentOffers[paymentIndex];
          return CouponCard(
            amount: payment['amount']!,
            title: payment['title']!,
            description: payment['description']!,
            onApplyPressed: () {
              print('Apply pressed for ${payment['title']}');
            },
            onReadMorePressed: () {
              print('Read more pressed for ${payment['title']}');
            },
          );
        },
      ),
    );
  }
}