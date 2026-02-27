import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/features/presentation/screens/home/widgets/discount_offer_card.dart';
import 'package:localwise/features/presentation/screens/home/widgets/ending_offer_card.dart';
import 'package:localwise/features/presentation/screens/home/widgets/popular_offer_card.dart';
import 'package:localwise/features/presentation/screens/home/widgets/top_offer.dart';
import '../../../../core/utils/app_images.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/offer_card.dart';
import 'widgets/category_item.dart';
import 'widgets/spotlight_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: Column(
        children: [
          const HomeAppBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                color: MyColors.bgColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      0.2.h.heightBox,
                      /// Offer Card
                      const OfferCard(),
                      .2.h.heightBox,
                      /// Categories
                      _sectionHeader("Categories"),
                      0.2.h.heightBox,
                      Container(
                        height: 14.h,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: const [
                            CategoryItem(
                              title: "Restaurants",
                              image: Images.Restaurants,
                              subtitle: "",
                            ),
                            CategoryItem(
                              title: "Salons",
                              image: Images.Restaurants,
                              subtitle: "",
                            ),
                            CategoryItem(
                              title: "Cafes",
                              image: Images.Restaurants,
                              subtitle: "",
                            ),
                            CategoryItem(
                              title: "Retail",
                              image: Images.Restaurants,
                              subtitle: "",
                            ),
                            CategoryItem(
                              title: "Barbers",
                              image: Images.Restaurants,
                              subtitle: "",
                            ),
                          ],
                        ),
                      ),

                      /// Spotlight
                      _sectionHeader("In the spotlight"),
                      0.2.h.heightBox,
                      const SpotlightCard(),
                      0.2.h.heightBox,
                      _sectionHeader("Popular Offers"),
                      0.2.h.heightBox,
                      const PopularOfferCard(
                        image: Images.Bondi,
                        title: "Bondi Beans Cafe",
                        subtitle: "50-70% OFF",
                        rating: "4.8",
                      ),
                      0.2.h.heightBox,
                      _sectionHeader("Offers Ending Soon"),
                      0.1.h.heightBox,
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 3, // 🔥 change according to your list length
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 0.1.h),
                            child: const EndingOfferCard(
                              image: Images.banner,
                              title: "20% Off Any Flat White",
                              subtitle: "Bondi Beans Cafe",
                            ),
                          );
                        },
                      ),
                      0.1.h.heightBox,
                      _sectionHeader("20-60% OFF"),
                      3.heightBox,
                      GridView.builder(
                        itemCount: 4,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 2.h,
                          crossAxisSpacing: 3.w,
                          childAspectRatio: 0.80,
                        ),
                        itemBuilder: (context, index) {
                          return DiscountOfferCard(
                            image: Images.banner,
                            title: "Bondi Beans Cafe",
                            discount: "60% Off",
                            distance: "0.7 km",
                            rating: "4.8",
                          );
                        },
                      ),
                      /// Categories
                      3.heightBox,
                      _sectionHeader("Popular locations"),
                      0.2.h.heightBox,
                      Container(
                        height: 14.h,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: const [
                            CategoryItem(
                              title: "Bondi Beach",
                              image: Images.beach,
                              subtitle: "95 places",
                            ),
                            CategoryItem(
                              title: "The Rocks",
                              image: Images.beach,
                              subtitle: "95 places",
                            ),
                            CategoryItem(
                              title: "Newtown",
                              image: Images.beach,
                              subtitle: "95 places",
                            ),
                            CategoryItem(
                              title: "Paddington",
                              image: Images.beach,
                              subtitle: "95 places",
                            ),
                            CategoryItem(
                              title: "Glebe",
                              image: Images.beach,
                              subtitle: "95 places",
                            ),
                          ],
                        ),
                      ),
                      _sectionHeader("Top offer of this month"),
                      3.heightBox,
                      GridView.builder(
                        itemCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          mainAxisSpacing: 1.h,
                          crossAxisSpacing: 3.w,
                          childAspectRatio: 0.92,
                        ),
                        itemBuilder: (context, index) {
                          return TopOfferCard(
                            image: Images.Barber,
                            title: "Aussie Cuts Barber Co.",
                            discount: "Flat 20% off on visits",
                            distance: "0.7 km",
                            rating: "4.8",
                            offer: "+2 offers",
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 4.5.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Urbanist',
          ),
        ),
        Text(
          "View all →",
          style: TextStyle(
            fontSize: 4.sp,
            color: Colors.red,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
