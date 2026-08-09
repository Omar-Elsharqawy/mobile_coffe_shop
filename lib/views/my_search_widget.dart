import 'package:flutter/material.dart';
import 'package:mobile_coffee_shop/theme/app_theme.dart';
import 'package:mobile_coffee_shop/views/my_icon_button.dart';
class MySearchWidget extends StatelessWidget {
  const MySearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: TextField(
          decoration: InputDecoration(
            prefixIcon:Container(
              child: Icon(Icons.search,size: 28,),
            ) ,
            hint:Text('Search coffee',style: TextStyle(fontSize: 18,color: MyColor.subTitleText),),
            fillColor:Color(0xff2A2A2A) ,
            filled: true,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.transparent),
            ),
            focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          ),
        )),
        SizedBox(width: 16,),
        MyIconButton(
          onTap: (){
          },

        ),
      ],
    );
  }
}
