import 'package:flutter/material.dart';
class MyHomeBanner extends StatelessWidget {
  const MyHomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Container(
        height:140 ,
        width: 370,
        child:Image.asset('assets/coffee9.jpeg') ,
      ),
    );
  }
}
