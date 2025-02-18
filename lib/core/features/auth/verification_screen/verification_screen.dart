

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_pin_code/custom_pin_code.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/features/auth/controller/auth_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';


class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {

  String? email;

  final authController = Get.put(AuthController());


  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context,constraints){

      final isTablet = constraints.maxWidth > 600;

      return Scaffold(
        backgroundColor: AppColors.appColors,
        appBar: CustomRoyelAppbar(titleName:  "",leftIcon: true,),
        body: SingleChildScrollView(
          child: Obx(
             () {
              return Column(

                mainAxisAlignment: MainAxisAlignment.center,
                children: [


                  Column(
                    children: [

                      CustomText(
                        top: 24.h,
                        text: AppStrings.enterCode,
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        bottom: 20.h,
                        color: AppColors.white,
                      ),
                      CustomText(
                        text: AppStrings.enterTheCodeTitle,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        maxLines: 2,
                        bottom: 12.h,
                        color: AppColors.white,
                      ),

                      CustomText(
                        text: AppStrings.emailVerification,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        maxLines: 2,
                        bottom: 16.h,
                        color: AppColors.white,
                      ),

                     SizedBox(
                       height: 24.h,
                     ),
                     Container(
                       padding: const EdgeInsets.only(top: 32,left: 12,right: 12),
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
                         color: Colors.white,
                       ),
                       height: MediaQuery.sizeOf(context).height,
                       width: MediaQuery.sizeOf(context).width,
                       child: Column(
                         children: [

                           Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               CustomText(
                                 text: "Code",
                                 fontSize: 15,
                                 fontWeight: FontWeight.w600,
                                 maxLines: 2,
                                 bottom: 16.h,
                                 color: AppColors.black_80,
                               ),

                               CustomText(
                                 text: " Resend in.50sec",
                                 fontSize: 15,
                                 fontWeight: FontWeight.w500,
                                 maxLines: 2,
                                 bottom: 16.h,
                                 color: AppColors.black_80,
                                 decoration: TextDecoration.underline,
                               ),
                             ],
                           ),

                           CustomPinCode(controller: authController.otpController.value),

                           SizedBox(height: 16.h),

                           ///============ confirm Button ============
                           CustomButton(
                             onTap: () {

                            Get.toNamed(AppRoutes.forgotPassword);
                             },
                             title: AppStrings.verifyButton,
                             height: isTablet?60.h:60.h,
                             fontSize: isTablet ? 10.sp : 14.sp,
                              fillColor: AppColors.appColors,
                           ),
                         ],
                       ),
                     )
                    ],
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

