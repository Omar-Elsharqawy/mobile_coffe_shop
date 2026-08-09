import 'package:flutter/material.dart';
import 'package:mobile_coffee_shop/theme/app_theme.dart';

class MyGenralButton extends StatelessWidget {
  final String name;
  final Function()? onPressed;
  const MyGenralButton({super.key, required this.name, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 56,
      color: MyColor.primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16),),
      onPressed: onPressed,
      child: Text(
        name,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
