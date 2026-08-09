import 'package:flutter/material.dart';
import 'package:mobile_coffee_shop/theme/app_theme.dart';

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Location',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: MyColor.subTitleText,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Bilzen, Tanjungbalai',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
