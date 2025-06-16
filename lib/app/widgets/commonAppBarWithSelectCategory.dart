import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBarWithSelectCategory extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Widget bottomTabs;

  const CustomAppBarWithSelectCategory({
    super.key,
    required this.title,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
    required this.bottomTabs,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 15,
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
      bottom: PreferredSize(preferredSize: const Size.fromHeight(40), child: bottomTabs
          /*Column(
            children: [
              Container(
                decoration: BoxDecoration(
                    color: whiteColor,
                    boxShadow: [BoxShadow(blurRadius: 2, spreadRadius: 1, offset: const Offset(0, 3), color: Colors.grey.shade300)]),
                child: TextField(
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Select Category',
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
                      )),
                ),
              ),
            ],
          )*/
          ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(130);
}
