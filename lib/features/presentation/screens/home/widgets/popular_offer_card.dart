import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/core/utils/app_colors.dart';

class PopularOfferCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String rating;

  const PopularOfferCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45.w,
      margin: EdgeInsets.only(right: 4.w),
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
                  height: 15.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: 1.h,
                right: 2.w,
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star,
                          color: Colors.black, size: 12),
                      0.5.widthBox,
                      Text(
                        rating,
                        style: TextStyle(fontSize: 2.5.sp,color: MyColors.blackColor,     fontFamily: 'Urbanist',fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 4.sp,
                        fontWeight: FontWeight.w600,color: MyColors.blackColor,     fontFamily: 'Urbanist',)),
                0.5.heightBox,
                Text(subtitle,
                    style: TextStyle(
                        fontSize: 3.sp,
                        color: Colors.grey)),
              ],
            ),
          )
        ],
      ),
    );
  }
}