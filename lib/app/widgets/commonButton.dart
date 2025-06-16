import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../theme/app_text_theme.dart';

class CommonButton extends StatefulWidget {
  Color buttonColor;
  String buttonName;
  Color textColor;
  double? width;
  VoidCallback onClick;
  CommonButton({super.key, required this.buttonColor, required this.textColor, required this.onClick, required this.buttonName, this.width});

  @override
  State<CommonButton> createState() => _CommonButtonState();
}

class _CommonButtonState extends State<CommonButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onClick,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 15),
        height: 57,
        width: widget.width,
        decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xff59AF12), Color(0xff5FB519)]),
            color: greenColor,
            borderRadius: BorderRadius.circular(5),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff6CC51D).withOpacity(0.5),
                blurRadius: 9,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: const Color(0xff6CC51D).withOpacity(0.3),
                blurRadius: 9,
                spreadRadius: 1,
                offset: const Offset(0, 5),
              ),
            ]),
        child: Center(
          child: Text(widget.buttonName,
              style: splashTextStyle.copyWith(
                fontWeight: FontWeight.w600,
                color: widget.textColor,
              )),
        ),
      ),
    );
  }
}
