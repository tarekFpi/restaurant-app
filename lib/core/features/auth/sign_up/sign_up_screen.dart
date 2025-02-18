import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:restaurant_booking/core/components/custom_image/custom_image.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_icons/app_icons.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appColors,
      appBar: CustomRoyelAppbar(titleName: "",leftIcon: true,),
      body: LayoutBuilder(
        builder: (context, constraints) {

          final isTablet = constraints.maxWidth > 600;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 8.h),

                CustomText(
                  text: AppStrings.signUp,
                  fontSize:24, // Adjust font size for tablet
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  bottom: 16.h,
                  left: 12,
                ),

                CustomText(
                  text: "Please sign up to get started",
                  fontSize:  16, // Adjust font size for tablet
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  bottom: 16.h,
                  left: 12,
                ),

                SizedBox(height: 24.h),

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

                        /// name Field
                        CustomFormCard(
                          title: AppStrings.name,
                          hintText: AppStrings.enterYourName,
                          hasBackgroundColor: true,
                          controller: TextEditingController(),
                        ),


                        /// Email Field
                        CustomFormCard(
                          title: AppStrings.email,
                          hintText: AppStrings.enterYourEmail,
                          hasBackgroundColor: true,
                          controller: TextEditingController(),
                        ),


                        /// name Field
                        CustomFormCard(
                          title: AppStrings.phoneNumber,
                          hintText: AppStrings.phoneNumber,
                          hasBackgroundColor: true,
                          controller: TextEditingController(),
                        ),

                        /// Password Field fieldBorderRadius
                        CustomFormCard(
                          titleColor: Colors.black,
                          title: AppStrings.password,
                          hintText: "**********",
                          hasBackgroundColor: true,
                          isPassword: true,
                          controller: TextEditingController(),
                        ),

                        /// Password Field fieldBorderRadius
                        CustomFormCard(
                          titleColor: Colors.black,
                          title: AppStrings.reType,
                          hintText: "**********",
                          hasBackgroundColor: true,
                          isPassword: true,
                          controller: TextEditingController(),
                        ),

                        SizedBox(height: isTablet ? 30.h : 20.h),


                        /// Sign Up Button
                        CustomButton(
                          height: isTablet?70:60,
                          onTap: () {

                            Get.toNamed(AppRoutes.loginScreen);

                          },
                          title: AppStrings.singUpText,
                          fontSize: isTablet ? 16 : 14,
                          fillColor: AppColors.appColors,
                        ),

                        SizedBox(height: 16.h),

                        /// Navigate to singUP
                        Center(
                          child: GestureDetector(
                            onTap: () {

                              Get.toNamed(AppRoutes.loginScreen);

                            },
                            child: Text.rich(
                              TextSpan(
                                text: 'Have an account?',
                                style: TextStyle(fontSize: isTablet?16:14, fontWeight: FontWeight.w500),
                                children: [
                                  TextSpan(
                                    text: '  SIGN IN!',
                                    style: TextStyle(fontSize: isTablet?16: 14, fontWeight: FontWeight.bold, color: Colors.red),
                                  ),
                                ],
                              ),
                            ),
                          ),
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
