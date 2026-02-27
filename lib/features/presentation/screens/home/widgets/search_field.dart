import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';

import '../../../../../core/utils/app_images.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4.5.h,
      width: 78.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: Image.asset(Images.search,scale: 3.5,),
          hintText: "Search businesses or services",
          border: InputBorder.none,
        ),
      ),
    );
  }
}