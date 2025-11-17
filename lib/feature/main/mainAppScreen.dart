

import 'package:bookia_store/core/constant/appImages.dart';
import 'package:bookia_store/core/utils/appColor.dart';
import 'package:bookia_store/feature/home/Presentation/page/home_Screen.dart';
import 'package:bookia_store/feature/welcome/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int currentIndex=0;
  List<Widget> pages=[

    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor:Colors.yellow ,
          selectedItemColor:AppColor.primaryColor ,
          unselectedItemColor:Colors.grey ,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels:false ,
          showUnselectedLabels:false,
          currentIndex:currentIndex,
          onTap:(index){

            setState(() {
              currentIndex=index;
            });
          },

          items: <BottomNavigationBarItem>[

            _navigateItem(AppImages.home,'Home'),
            _navigateItem(AppImages.bookmark,'Bookmark'),
            _navigateItem(AppImages.category,'Cart'),
            _navigateItem(AppImages.profile,'Profile'),

          ]

      ),
    );
  }
}

BottomNavigationBarItem _navigateItem( String path,String label) {
  return BottomNavigationBarItem(
    activeIcon: SvgPicture.asset(path,
      colorFilter: ColorFilter.mode(AppColor.primaryColor, BlendMode.srcIn),
    ),
    icon: SvgPicture.asset(path),
    label: label,
  );

}