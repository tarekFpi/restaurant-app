
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/features/profile/profile_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:get/get.dart';

class OpenDetailsScreen extends StatefulWidget {
  const OpenDetailsScreen({super.key});

  @override
  State<OpenDetailsScreen> createState() => _OpenDetailsScreenState();
}

class _OpenDetailsScreenState extends State<OpenDetailsScreen> {

  final profile_controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appColors,
      appBar: CustomRoyelAppbar(titleName: "Apply for  partnership",leftIcon: true,fontSize: 22.sp,),
      body: LayoutBuilder(
        builder: (context, constraints) {

          final isTablet = constraints.maxWidth > 600;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                SizedBox(height: 24.h),

                CustomText(
                  text: "Open Details",
                  fontSize:24, // Adjust font size for tablet
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  bottom: 8.h,
                  left: 12,
                ),

                Container(
                  padding: const EdgeInsets.only(top: 24,),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
                    color: Colors.white,

                  ),
                  height: MediaQuery.sizeOf(context).height,
                  width: MediaQuery.sizeOf(context).width,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [



                        /// Website URl
                        CustomFormCard(
                          title: "Regular hours",
                          hintText: "9:00 AM - 20:00 PM",
                          hasBackgroundColor: true,
                          controller: TextEditingController(),
                        ),


                        /// Website URl
                        CustomFormCard(
                          title: "Website URl",
                          hintText: "http:www.oustoni.com",
                          hasBackgroundColor: true,
                          controller: TextEditingController(),
                        ),


                        /// Cuisine type
                        CustomFormCard(
                          title: "Cuisine type",
                          hintText: "Italian Cusine",
                          hasBackgroundColor: true,
                          controller: TextEditingController(),
                        ),

                        /// Average price range
                        CustomFormCard(
                          title: "Average price range",
                          hintText: "\$\$",
                          hasBackgroundColor: true,
                          controller: TextEditingController(),
                        ),

                        SizedBox(height: 20.h),

                        /// Save Button
                        CustomButton(
                          height: isTablet?70:60,
                          onTap: () {
                            Get.toNamed(AppRoutes.reservationPoliciesScreen);
                          },
                          title: "Save",
                          fontSize: isTablet ? 16 : 14,
                          fillColor: AppColors.appColors,
                        ),

                      ],
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
