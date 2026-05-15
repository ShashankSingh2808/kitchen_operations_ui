import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_textstyles.dart';
import '../views/live_orders_screen.dart';
import '../views/shelf_life_screen.dart';

class CustomTabs extends StatelessWidget{

  final int selectedIndex;
  const CustomTabs({super.key,
    required this.selectedIndex,
  });
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          const SizedBox(width: 12),
         GestureDetector(
           onTap: (){
             Navigator.pop(context);
           },
           child: Container(
             padding: EdgeInsets.symmetric(
               horizontal: 16,
               vertical: 8,
             ),
             decoration: BoxDecoration(
               color:
                 selectedIndex == 0
                 ? AppColors.black
                     : AppColors.grey,
               borderRadius: BorderRadius.circular(20)
             ),
             child: Text(
               "Schedule",
               style: AppTextStyles.tabText.copyWith(
                 color:
                 selectedIndex == 0
                     ? Colors.white
                     : AppColors.lightblack,
               ),
             ),
           ),
         ),
          const SizedBox(width: 8),
          GestureDetector(

            onTap: (){
               Navigator.push(
                   context,
               MaterialPageRoute(builder: (context) =>  LiveOrdersScreen()
               ),
               );
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                  color:
                  selectedIndex == 1
                      ? AppColors.black
                      : AppColors.grey,
                  borderRadius: BorderRadius.circular(20)
              ),
              child: Text(
                "Live Orders",
                style: AppTextStyles.tabText.copyWith(
                    color:
                    selectedIndex == 1
                        ? AppColors.white
                        : AppColors.lightblack
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(

            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ShelfLifeScreen(),
                ),
              );

            },

            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),

              decoration: BoxDecoration(
                color:
                    selectedIndex == 2
                  ? AppColors.black
                    : AppColors.grey,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Text(
                "Shelf Life Items",

                style: AppTextStyles.tabText.copyWith(
                  color:
                    selectedIndex == 2
                      ? AppColors.white
                        : AppColors.lightblack

                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
                color: AppColors.grey,
                borderRadius: BorderRadius.circular(20)
            ),
            child: Text(
              "Preprepared Items",
              style: AppTextStyles.tabText.copyWith(
                  color: AppColors.lightblack
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
                color: AppColors.grey,
                borderRadius: BorderRadius.circular(20)
            ),
            child: Text(
              "Leftover",
              style: AppTextStyles.tabText.copyWith(
                  color: AppColors.lightblack
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
                color: AppColors.grey,
                borderRadius: BorderRadius.circular(20)
            ),
            child: Text(
              "Purchase Confirmation",
              style: AppTextStyles.tabText.copyWith(
                  color: AppColors.lightblack
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
                color: AppColors.grey,
                borderRadius: BorderRadius.circular(20)
            ),
            child: Text(
              "Current Stock",
              style: AppTextStyles.tabText.copyWith(
                  color: AppColors.lightblack
              ),
            ),
          ),
        ],
      ),
    );
  }
}
