import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/core/utils/app_colors.dart';

import '../../../../../core/utils/app_images.dart';

class TopOfferCard extends StatelessWidget {
  final String image;
  final String title;
  final String discount;
  final String rating;
  final String distance;
  final String offer;

  const TopOfferCard({
    super.key,
    required this.image,
    required this.title,
    required this.discount,
    required this.rating,
    required this.distance,
    required this.offer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45.w,
      // margin: EdgeInsets.only(right: 4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(4.r)),
                child: Image.asset(
                  image,
                  height: 25.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 2.w,
                top: 1.h,
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: Colors.white70,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child:Image.asset(Images.wishlist,height: 2.8.h,)
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title,
                        style: TextStyle(
                            fontSize: 4.sp,
                            fontWeight: FontWeight.w600)),

                    30.widthBox,

                    Container(
                        padding:
                        EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.3.h),
                        decoration: BoxDecoration(
                          color: MyColors.green,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child:    Row(
                          children: [
                            const Icon(Icons.star,
                                color: MyColors.whiteColor, size: 14),
                            1.widthBox,
                            Text(rating,
                                style: TextStyle(
                                    fontSize: 4.sp,
                                    color: MyColors.whiteColor,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                    ),
                  ],
                ),
                1.heightBox,
                Row(
                  children: [
                    Text(distance,
                        style: TextStyle(
                            fontSize: 4.sp,
                            color: MyColors.grayColor)),
                    5.widthBox,
                    Text("Barbers • ₹500 for two", style: TextStyle(fontSize: 4.sp,color: MyColors.blackColor)),
                    2.widthBox,
                  ],
                ),
                1.5.heightBox,
                Row(
                  children: [
                    Container(
                      height: 3.5.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: MyColors.bgColor
                            
                      ),

                        child: Image.asset(Images.offer1,scale: 2.5,)),
                    2.widthBox,
                    Text(discount,
                        style: TextStyle(
                            fontSize: 4.sp,
                            color: MyColors.grayColor,fontWeight: FontWeight.w600)),
                    12.widthBox,
                    Text(offer,
                        style: TextStyle(
                            fontSize: 4.sp,
                            color: MyColors.buttonTextColor,fontWeight: FontWeight.bold)),

                  ],
                ),
                0.5.heightBox,
                Row(
                  children: [
                    Container(
                        height: 3.5.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: MyColors.bgColor

                        ),


                        child: Image.asset(Images.offer2,scale: 2.5,)),
                    2.widthBox,
                    Text(discount,
                        style: TextStyle(
                            fontSize: 4.sp,
                            color: MyColors.grayColor,fontWeight: FontWeight.w600)),

                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}