import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_text_theme.dart';
import '../utils/strings.dart';

class CustomAppBarWithSearchField extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Function(String)? onChanged;

  const CustomAppBarWithSearchField({
    super.key,
    required this.title,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: whiteColor),
      ),
      actions: actions,
      backgroundColor: greenColor,
      leading: showBackButton
          ? InkWell(
              onTap: onBackPressed ?? () => Navigator.of(context).pop(),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Image.asset(
                  'assets/images/backArrow.png',
                  height: 16,
                  width: 23,
                  fit: BoxFit.contain,
                ),
              ),
            )
          : const SizedBox(),
      titleSpacing: showBackButton ? 0 : 15,
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(40),
          child: Container(
            margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
            decoration: BoxDecoration(color: whiteColor, borderRadius: BorderRadius.circular(12)),
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: selectCustomer,
                helperStyle: textFieldSearchTextStyle,
                prefix: const SizedBox(
                  width: 15,
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Image.asset(
                    'assets/images/arrowDown.png',
                    height: 9,
                    width: 18,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              onChanged: onChanged,
            ),
          )),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(120);
}
