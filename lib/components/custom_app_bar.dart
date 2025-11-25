import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? trailing;
  final Color backgroundColor;

  const CustomAppBar({
    super.key,
    this.trailing,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(shape: Border(bottom: BorderSide(color: Colors.black.withOpacity(0.1))),
      backgroundColor: backgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: Padding(
        padding: const EdgeInsets.only(left: 24),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/ICON2_cropped 3.png',
              height: 22,
              width: 24,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            SvgPicture.asset(
              'assets/icons/spacez-logo.svg',
              height: 17,
              width: 84,
            ),
          ],
        ),
      ),
      leadingWidth: 190,
      actions: trailing != null
          ? [trailing!]
          : [
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: PopupMenuButton<String>(
                  offset: const Offset(0, 40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.white,
                  shadowColor: Colors.black.withOpacity(0.1),
                  onSelected: (value) {
                    // Placeholder for menu actions
                  },
                  itemBuilder: (context) => [
                    _buildMenuItem('My Bookings'),
                    _buildMenuItem('Saved Stays'),
                    _buildMenuItem('Support'),
                    _buildMenuItem('Logout'),
                  ],
                  child: SvgPicture.asset(
                    'assets/icons/menu.svg',
                    height: 24,
                    width: 24,
                  ),
                ),
              ),
            ],
    );
  }

  PopupMenuItem<String> _buildMenuItem(String label) {
    return PopupMenuItem<String>(
      value: label,
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF4B4E4B),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

