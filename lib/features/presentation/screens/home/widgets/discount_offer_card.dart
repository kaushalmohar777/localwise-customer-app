import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';

class DiscountOfferCard extends StatelessWidget {
  final String image;
  final String title;
  final String discount;
  final String rating;
  final String distance;

  const DiscountOfferCard({
    super.key,
    required this.image,
    required this.title,
    required this.discount,
    required this.rating,
    required this.distance,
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
                  height: 15.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                left: 2.w,
                bottom: 1.h,
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: Color(0xffED604A),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    discount,
                    style: TextStyle(
                        fontSize: 3.sp,
                        color: Colors.white),
                  ),
                ),
              ),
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
                        fontWeight: FontWeight.w600)),
                1.heightBox,
                Row(
                  children: [
                    const Icon(Icons.star,
                        color: Colors.orange, size: 14),
                    1.widthBox,
                    Text(rating, style: TextStyle(fontSize: 4.sp)),
                    2.widthBox,
                    Text(distance,
                        style: TextStyle(
                            fontSize: 3.sp,
                            color: Colors.grey)),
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