import 'package:aryanherbals/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../theme/app_text_theme.dart';

class CommonTextFieldWidget extends StatefulWidget {
  final String hint;
  final String? aboveText;
  final int? maxLength;
  final double? height;
  bool obscureText;
  final Function onChanged;
  final bool? isEnable;
  TextInputType? keyboardType;
  final Function(String?) validator;
  int? maxLine;
  final TextEditingController controller;
  Widget? suffixWidget;
  CommonTextFieldWidget(
      {super.key,
      this.maxLine,
      this.keyboardType,
      required this.hint,
      required this.obscureText,
      this.aboveText,
      required this.controller,
      required this.onChanged,
      this.maxLength,
      this.height,
      this.isEnable,
      required this.validator,
      this.suffixWidget});

  @override
  State<CommonTextFieldWidget> createState() => _CommonTextFieldWidgetState();
}

class _CommonTextFieldWidgetState extends State<CommonTextFieldWidget> {
  @override
  String? errorText;
  bool hasFocus = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Focus(
        onFocusChange: (bool focus) {
          setState(() {
            hasFocus = focus;
          });
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Visibility(
                visible: widget.aboveText != null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    " ${widget.aboveText}",
                    //style: AppTestStyle.searchFieldTextStyle.copyWith(color: baseColor, fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                )),
            Container(
              height: widget.height ?? 57,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(5), color: whiteColor, border: Border.all(color: textFieldBorderColor, width: 1)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      controller: widget.controller,
                      obscureText: widget.obscureText ? true : false,
                      keyboardType: widget.keyboardType,
                      maxLength: widget.maxLength ?? 50,
                      maxLines: widget.maxLine ?? 1,
                      scrollPadding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 50 * 4),
                      style: customerNameTextStyle.copyWith(color: greyColor),
                      decoration: InputDecoration(
                        hintText: widget.hint,
                        enabled: widget.isEnable ?? true,
                        counterText: "",
                        //hintStyle: AppTestStyle.searchFieldTextStyle,
                        contentPadding: const EdgeInsets.only(right: 10, left: 20, bottom: 4),
                        errorStyle: const TextStyle(height: 0),
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        border: InputBorder.none,
                        isDense: true,
                      ),
                      onChanged: (value) {
                        setState(() {
                          errorText = null;
                          widget.onChanged(value);
                        });
                      },
                    ),
                  ),
                  widget.suffixWidget ?? const SizedBox(),
                  const SizedBox(
                    width: 15,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
