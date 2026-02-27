import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/features/presentation/screens/home/widgets/search_field.dart';

import '../../../../../core/utils/app_images.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.w),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xffED604A), Color(0xff432A3F)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [

                Image.asset(Images.location,color: MyColors.whiteColor,),
              0.5.w.widthBox,
              0.7.h.heightBox,
              Text(
                "Sydney, NSW 2000",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Urbanist',
                  fontSize: 4.sp,
                ),
              ),
             const Spacer(),
              CircleAvatar(
                radius: 15,

                backgroundColor: Colors.white.withOpacity(0.25),
                child: Image.asset(Images.notification,color: MyColors.whiteColor,),

              ),
            ],
          ),
         // 16.h.heightBox,
          Row(
            children: [
              const SearchField(),
              0.6.w.widthBox,
              Container(
               height: 4.h,
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: MyColors.grayColor)
                  ),

                  child: Image.asset(Images.filter,color: MyColors.whiteColor,)),
            ],
          )
        ],
      ),
    );
  }
}