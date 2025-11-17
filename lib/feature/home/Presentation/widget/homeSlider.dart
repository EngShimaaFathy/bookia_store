
import 'package:bookia_store/core/utils/appColor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:bookia_store/core/constant/appImages.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class HomeSlider extends StatefulWidget {
  const HomeSlider({super.key});

  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {

  int activeIndex=0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: 5,
          itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
            return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(AppImages.cover, fit: BoxFit.cover,height: 100,width: double.infinity,));
          },
          options: CarouselOptions(
              autoPlay: false,
              enlargeCenterPage: true,
              viewportFraction: 1,
              aspectRatio: 2.0,
              initialPage: 0,
              onPageChanged: (index,reason){
                setState(() {

                  activeIndex=index;
                });

              }
          ),
        ),
        Gap(15),
        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: 3,
          effect:ExpandingDotsEffect(
              dotHeight: 7,
              dotWidth: 7,
              spacing: 4,
              expansionFactor: 4,
              activeDotColor: AppColor.primaryColor,
              dotColor: AppColor.greyColor
          ),
        ),
      ],
    );
  }
}
