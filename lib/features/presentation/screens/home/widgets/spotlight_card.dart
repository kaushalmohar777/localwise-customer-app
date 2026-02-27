import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';

import '../../../../../core/utils/app_images.dart';

class SpotlightCard extends StatelessWidget {
  const SpotlightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.r),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(5.r)),
            child: Image.asset(
              Images.Cafe,
              height:25.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Bondi Beans Cafe",
                  style: TextStyle(
                      fontSize: 5.sp, fontWeight: FontWeight.bold),
                ),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 18),
                    0.1.w.widthBox,
                    Text("4.8 (342)", style: TextStyle(fontSize: 5.sp,)),
                    0.1.w.widthBox,
                    Text("3.2km", style: TextStyle(fontSize: 4.sp)),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}