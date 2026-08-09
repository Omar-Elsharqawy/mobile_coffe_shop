import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
class MyIconButton extends StatelessWidget {
  final Function() onTap;
  const MyIconButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){},
      child: Container(
        height: 52,
        width: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadiusGeometry.circular(22),
          color: MyColor.primaryColor,
        ),
        child: Icon(Icons.settings,color: Colors.white,),
      ),
    );
  }
}
