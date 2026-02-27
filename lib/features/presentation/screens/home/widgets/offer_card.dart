import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';

import '../../../../../core/utils/app_images.dart';

class OfferCard extends StatelessWidget {
  const OfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22.h,
      width: 100.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: const DecorationImage(
          image: AssetImage(Images.banner),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.only(left: 4.w,bottom: 2.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: .5.h),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text("Limited offer",
                  style: TextStyle(color: Colors.white, fontSize: 3.sp,fontWeight: FontWeight.bold,     fontFamily: 'Urbanist',),),
            ),
            0.1.h.heightBox,
            Text(
              "20% Off Any Flat White",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 5.sp,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.bold),
            ),
            Text(
              "Bondi Beans Cafe",
              style: TextStyle(color: Colors.white, fontSize: 3.5.sp,fontWeight: FontWeight.w400,     fontFamily: 'Urbanist',),
            ),
          ],
        ),
      ),
    );
  }
}