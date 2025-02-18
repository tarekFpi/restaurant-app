import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_image/custom_image.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/features/splash/model/unbording_model.dart';
import 'package:restaurant_booking/core/features/splash/onboarding_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_images/app_images.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatelessWidget {
    OnboardingScreen({super.key});

  final onboardingController = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth > 600; // Detect if it's a tablet

          return Obx(
             () {
              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16, // Adjust padding for tablets
                  vertical:   16,  // More space for tablets
                ),
                child: Column(
                   mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        CustomImage(
                            imageSrc: contents[onboardingController.currentIndex.value].image,
                            ),

                     ///Image.asset(contents[onboardingController.currentIndex.value].image),

                        SizedBox(
                          height: 16.h,
                        ),
                        CustomText(
                          text: contents[onboardingController.currentIndex.value].name,
                          fontSize: isTablet ? 42 : 18, // Bigger text for tablets
                          fontWeight: FontWeight.w700,
                          color: AppColors.black_80,
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: isTablet ? 30 : 10),
                        // More spacing for tablets
                        CustomText(
                          text: contents[onboardingController.currentIndex.value].details,
                          fontSize:12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black_80,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),

                    Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          3,
                       (index) => buildDot(index, context),
                        ),
                      ),
                    ),
                 Column(
                children: [

                  CustomButton(
                    onTap: () {

                      if(onboardingController.currentIndex.value<2){
                        onboardingController.currentIndex.value = onboardingController.currentIndex.value+1;
                      }else{
                         Get.toNamed(AppRoutes.loginScreen);
                      }
                    },
                    title: onboardingController.currentIndex.value >= 2
                        ? 'Get Started'
                        : AppStrings.next,
                     fontSize: 16.sp, // Bigger button text for tablets
                    width: double.infinity,
                    height: isTablet?70:60,
                    fillColor: AppColors.appColors,
                    // Wider button on tablets
                  ),

                  SizedBox(
                    height: 16.h,
                  ),

                  InkWell(
                    onTap: (){
                      Get.toNamed(AppRoutes.loginScreen);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomText(
                        text: AppStrings.skip,
                        fontSize: 16.sp, // Bigger text for tablets
                        fontWeight: FontWeight.w700,
                        color: AppColors.grey_1,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
                )
                  ],
                ),
              );
            }
          );
        },
      ),
    );
  }

    buildDot(int index, BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 8),
      child: Container(
        height: 12,
        width: onboardingController.currentIndex.value == index ?12 : 12,
        margin: EdgeInsets.only(right: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: onboardingController.currentIndex.value== index ? AppColors.appColors : AppColors.brinkPink,

        ),
      ),
    );
  }
}