import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String image;
  final String subtitle;

  const CategoryItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16,),
      child: Column(
        children: [
         Image.asset(image),
          0.05.h.heightBox,
          Text(
            title,
            style: TextStyle(fontSize: 4.sp,fontWeight: FontWeight.bold,    fontFamily: 'Urbanist',),
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 2.5.sp,fontWeight: FontWeight.w600,    fontFamily: 'Urbanist',),
          )
        ],
      ),
    );
  }
}