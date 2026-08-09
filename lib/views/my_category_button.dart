import 'package:flutter/material.dart';
import 'package:mobile_coffee_shop/models/category_model.dart';
import '../theme/app_theme.dart';

class MyCategoryButton extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;
  final Function() onTap;
  const MyCategoryButton({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: isSelected
                ? MyColor.primaryColor
                : Color(0xffEDEDED),
          ),
          child: Text(
            category.name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
    );
  }
}