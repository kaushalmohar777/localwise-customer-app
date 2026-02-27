import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';

class EndingOfferCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const EndingOfferCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(3.r),
            child: Image.asset(
              image,
              height: 9.h,
              width: 20.w,
              fit: BoxFit.cover,
            ),
          ),
          3.widthBox,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(title,
                    style: TextStyle(
                        fontSize: 4.sp,
                        fontWeight: FontWeight.w600,     fontFamily: 'Urbanist',)),
                0.5.heightBox,
                Text(subtitle,
                    style: TextStyle(
                        fontSize: 3.sp,
                        color: Colors.grey)),
                1.heightBox,
                Row(
                  children: [
                    Container(
                      width: 1.w,
                      height: 1.w,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    1.widthBox,

                    Text("Ends in 2 days",
                        style: TextStyle(fontSize: 2.5.sp,fontWeight: FontWeight.w600,     fontFamily: 'Urbanist',)),

                    25.widthBox,
                    GestureDetector(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 1.h),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: Text(
                          "Claim now",
                          style: TextStyle(
                              fontSize: 2.5.sp,
                              color: Colors.red,fontWeight: FontWeight.bold,     fontFamily: 'Urbanist',),
                        ),
                      ),
                    )
                  ],
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}