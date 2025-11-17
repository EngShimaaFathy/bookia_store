

import 'package:bookia_store/core/constant/appImages.dart';
import 'package:bookia_store/core/utils/appColor.dart';
import 'package:bookia_store/core/utils/textStyle.dart';
import 'package:bookia_store/feature/auth/presentation/widget/mainButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

class Bestseller extends StatelessWidget {
  const Bestseller({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Best Seller',style: TextStyle(),),
        Gap(15),
        Text('Best Seller'),
        GridView.builder(
          shrinkWrap: true,
          physics:NeverScrollableScrollPhysics(),
          itemCount: 6,
          gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            mainAxisExtent: 300,
          ),
          itemBuilder: (context,index){
            return Container(
              decoration: BoxDecoration(
              color: AppColor.cardColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                        AppImages.home,
                      width: double.infinity,
                      height: 175,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Gap(8),
                  Expanded(
                      child:Text(
                        index==0?'Book Name':'Book Name Name Name ',
                        style: TextStyles.textStyle18,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      )
                  ),
                  Gap(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('\$12.99',style: TextStyles.textStyle16,),
                      Mainbutton(onPressed: (){}, width: 60, height: 30, bgColor: AppColor.greyColor, textColor: textColor)
                    ],
                  )






                ],
              ),
            );
          },
        )
        
      ],
    );
  }
}
