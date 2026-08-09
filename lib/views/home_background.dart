import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
class HomeBackground extends StatelessWidget {
  const HomeBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Expanded(child: Container(
            color: MyColor.titleBlackText,
          ),),
          Expanded(flex: 2,child:Container()),

        ],
      ),
    ) ;
  }
}
