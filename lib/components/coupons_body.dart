import 'package:flutter/material.dart';
import 'package:spacez_task/components/booking_offer_sheet.dart';
import 'package:spacez_task/components/booking_success_dialog.dart';
import 'package:spacez_task/components/coupon_card.dart';
import 'package:spacez_task/components/page_header.dart';

class CouponsBody extends StatefulWidget {
  const CouponsBody({super.key});

  @override
  State<CouponsBody> createState() => _CouponsBodyState();
}

class _CouponsBodyState extends State<CouponsBody> {
  final ScrollController _scrollController = ScrollController();
  bool _hasTriggeredAtBottom = false;
  bool _isSheetVisible = false;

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
          await showBookingSuccessDialog(context);
        },
      ),
    );
    _isSheetVisible = false;
  }

  @override
  Widget build(BuildContext context) {
    final totalItems = 1 + coupons.length + 1 + paymentOffers.length;
    final paymentHeadingIndex = 1 + coupons.length;

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: totalItems,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const PageHeader(title: 'Coupons');
        }

        if (index == paymentHeadingIndex) {
          return const _PaymentOffersHeading();
        }

        if (index < paymentHeadingIndex) {
          final coupon = coupons[index - 1];
          return CouponCard(
            amount: coupon['amount']!,
            title: coupon['title']!,
            description: coupon['description']!,
            onApplyPressed: () => debugPrint('Apply pressed for ${coupon['title']}'),
            onReadMorePressed: () =>
                debugPrint('Read more pressed for ${coupon['title']}'),
          );
        }

        final paymentIndex = index - paymentHeadingIndex - 1;
        final payment = paymentOffers[paymentIndex];
        return CouponCard(
          amount: payment['amount']!,
          title: payment['title']!,
          description: payment['description']!,
          onApplyPressed: () =>
              debugPrint('Apply pressed for ${payment['title']}'),
          onReadMorePressed: () =>
              debugPrint('Read more pressed for ${payment['title']}'),
        );
      },
    );
  }
}

class _PaymentOffersHeading extends StatelessWidget {
  const _PaymentOffersHeading();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Text(
        'Payment offers:',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: const Color(0xFF4B4E4B),
            ),
      ),
    );
  }
}

