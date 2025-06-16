import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
      ),
      actions: actions,
      backgroundColor: greenColor,
      leading: InkWell(
        onTap: onBackPressed ?? () => Navigator.of(context).pop(),
        child: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Image.asset(
            'assets/images/backArrow.png',
          ),
        ),
      ),
      leadingWidth: showBackButton ? 40 : 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
