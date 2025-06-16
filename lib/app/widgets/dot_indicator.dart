import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class DotsIndicator extends StatelessWidget {
  final int dotsCount;
  final double position;

  const DotsIndicator({super.key, required this.dotsCount, required this.position});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(dotsCount, (index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              width: 8.0,
              height: 8.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: position.round() == index ? greenColor : dotIndicatorGrey,
              ),
            );
          })),
    );
  }
}
