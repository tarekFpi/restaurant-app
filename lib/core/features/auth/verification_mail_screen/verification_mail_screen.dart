
// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/features/auth/controller/auth_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';


class VerificationMailScreen extends StatelessWidget {
    VerificationMailScreen({super.key});

  final authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context,constraints){

      final isTablet = constraints.maxWidth > 600;

      return Scaffold(
        backgroundColor: AppColors.appColors,
         appBar: CustomRoyelAppbar(titleName:  "",leftIcon: true,),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [


              CustomText(
                top: 40.h,
                text: AppStrings.emailConfirmation,
                fontSize: 32,
                fontWeight: FontWeight.w600,
                bottom: 20.h,
                color: AppColors.white,
              ),

              CustomText(
                text: AppStrings.existing,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                maxLines: 2,
                bottom: 16.h,
                color: AppColors.white,
              ),

              CustomText(
                text: AppStrings.enterYourEmailForVerification,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                maxLines: 2,
                bottom: 24.h,
                color: AppColors.white,
              ),

              SizedBox(
                height: 42.h,
              ),
              Container(
                padding: const EdgeInsets.only(top: 24,left: 12,right: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
                  color: Colors.white,

                ),
                height: MediaQuery.sizeOf(context).height,
                width: MediaQuery.sizeOf(context).width,
                child:   Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [

                    ///============ Email ============ forgetEmailController
                    CustomFormCard(
                      title: AppStrings.email,
                      titleColor: Colors.black,
                      fontSize: isTablet?16:16,
                      hintText: AppStrings.enterYourEmail,
                      controller:authController.forgetEmailController.value,

                    ),

                    SizedBox(
                      height: 12.h,
                    ),

                    ///============ sendVerificationCode Button ============
                    CustomButton(
                      onTap: () {

                      Get.toNamed(AppRoutes.verificationScreen);

                      },
                      title: AppStrings.sendVerificationCode,
                      height: isTablet?60.h:60.h,
                      fontSize: isTablet ? 10.sp : 14.sp,
                      fillColor: AppColors.appColors,
                    ),
                  ],
                ),
              ),


            ],
          ),
        ),
      );
    });
  }
}

