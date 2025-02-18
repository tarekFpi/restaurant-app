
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


class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {

  String? email;

  final authController = Get.put(AuthController());



  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context,constraints){

      final isTablet = constraints.maxWidth > 600;

      return Scaffold(
        backgroundColor: AppColors.appColors,
        appBar: CustomRoyelAppbar(titleName:  AppStrings.resetPassword,leftIcon: true,),
        body: SingleChildScrollView(
          child: Obx(
             () {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: 48.h),
                  // Top section with text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Align(
                        alignment: Alignment.topLeft,
                        child: CustomText(
                          text: AppStrings.resetPassword,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          bottom: 20.h,
                          left: 12,
                          color: AppColors.white,
                        ),
                      ),
                      Container(
                        height: 1.h,
                        width: double.infinity,
                        color: AppColors.white,
                      ),
                    ],
                  ),

                  SizedBox(height: 48.h), // Add spacing if needed

             // Middle section with form fields
                Container(
                  padding: const EdgeInsets.only(top: 32,left: 12,right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
                    color: Colors.white,
                  ),
                  height: MediaQuery.sizeOf(context).height,
                  width: MediaQuery.sizeOf(context).width,
                  child:   Column(
                    children: [
                      CustomFormCard(
                        fontSize: isTablet?16:16,
                        title: AppStrings.newPassword,
                        hintText: AppStrings.password,
                        hasBackgroundColor: true,
                        isPassword: true,
                        controller: authController.resetNewPasswordController.value,
                      ),
                      CustomFormCard(
                        fontSize: isTablet?16:16,
                        title: AppStrings.confirmPassword,
                        hintText: AppStrings.enterYourPassword,
                        hasBackgroundColor: true,
                        isPassword: true,
                        controller: authController.resetConfirmPasswordController.value,
                      ),

                      SizedBox(height: 20), // Add spacing if needed

                      ///Bottom section with button
                      CustomButton(
                        onTap: () {

                          Get.toNamed(AppRoutes.loginScreen);

                        },
                        title: AppStrings.updatePasswordText,
                        height: isTablet?60.h:60.h,
                        fontSize: isTablet ? 10.sp : 14.sp,
                        fillColor: AppColors.appColors,
                      ),
                    ],
                  ),
                ),

                ],
              );
            }
          ),
        ),
      );
    });

  }
}

