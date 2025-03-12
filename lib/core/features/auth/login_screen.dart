
// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:restaurant_booking/core/components/custom_image/custom_image.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/features/auth/controller/auth_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_icons/app_icons.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  bool valuefirst = false;

  final authController = Get.put(AuthController());


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.appColors,
      appBar: CustomRoyelAppbar(titleName: "",leftIcon: false,),
      body: LayoutBuilder(
        builder: (context, constraints) {

          final isTablet = constraints.maxWidth > 600;

          return Obx(
                  () {
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      SizedBox(height: 8.h),

                      CustomText(
                        text: AppStrings.signin,
                        fontSize:24, // Adjust font size for tablet
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        bottom: 16.h,
                        left: 12,
                      ),

                      CustomText(
                        text: "Please sign in to your existing account",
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

                          /// Email Field
                          CustomFormCard(
                            title: AppStrings.email,
                            hintText: AppStrings.enterYourEmail,
                            hasBackgroundColor: true,
                            controller: authController.loginEmailController.value,
                          ),

                          /// Password Field fieldBorderRadius
                          CustomFormCard(
                            titleColor: Colors.black,
                            title: AppStrings.password,
                            hintText: AppStrings.enterYourPassword,
                            hasBackgroundColor: true,
                            isPassword: true,
                            controller: authController.loginPasswordController.value,
                          ),

                       /*   TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: "example@gmail.com",
                              hintStyle: TextStyle(color: Colors.grey.shade500),
                              filled: true,
                              fillColor: Colors.blueGrey.shade50, // Light background color
                              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12), // Rounded border
                                borderSide: BorderSide.none, // Remove border
                              ),
                            ),
                          ),*/

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Remember Me Checkbox
                              Row(
                                children: [

                                  Checkbox(
                                    value: valuefirst,
                                    checkColor: Colors.red,
                                    activeColor: Colors.grey,
                                    onChanged: (bool? newValue) {
                                      setState(() {
                                        valuefirst = newValue!;
                                      });
                                    },
                                  ),
                                  CustomText(
                                    text: "Remember me",
                                    fontSize: isTablet ? 14 : 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.appColors,
                                  ),
                                ],
                              ),

                              /// Forgot Password
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed(AppRoutes.verificationMailScreen);
                                },
                                child: CustomText(
                                  text: AppStrings.forgotPassword,
                                  fontSize: isTablet ? 14 : 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.appColors,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: isTablet ? 30.h : 20.h),

                          /// Login Button
                          CustomButton(
                            height: isTablet?70:60,
                            onTap: () {

                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  backgroundColor: Colors.white,
                                  insetPadding: EdgeInsets.all(8),
                                  contentPadding: EdgeInsets.all(8),
                                  title: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      Text(""),

                                     InkWell(
                                       onTap: (){
                                         Navigator.of(context).pop();
                                       },
                                         child: Icon(Icons.close))
                                    ],
                                  ),
                                  content: SizedBox(
                                    width: MediaQuery.sizeOf(context).width,
                                    height: MediaQuery.sizeOf(context).height/3,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [

                                         // Image.asset(AppImages.remove),

                                          CustomText(
                                            text:"Are you user or admin?",
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.black_80,
                                          ),


                                          SizedBox(
                                            height: 12.h,
                                          ),

                                          CustomButton(onTap: (){
                                            Navigator.of(context).pop();
                                            Get.toNamed(AppRoutes.homeScreen);
                                          },title:"User",height: 45.h,fontSize: 12.sp,fillColor: AppColors.appColors),

                                          SizedBox(
                                            height: 16.h,
                                          ),
                                          CustomButton(onTap: (){
                                            Navigator.of(context).pop();
                                            Get.toNamed(AppRoutes.adminHomeScreen);
                                          },title:"Admin",height:45.h,
                                            fontSize: 12.sp,
                                            fillColor: AppColors.appColors,
                                            isBorder: true,borderWidth: 1,
                                          ),

                                          SizedBox(
                                            height: 12.h,
                                          ),
                                          CustomText(
                                            text:"Choose one and explore the world of restaurants.",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.black_80,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );

                            },
                            title: AppStrings.logIn,
                            fontSize: isTablet ? 16 : 14,
                            fillColor: AppColors.appColors,
                          ),

                          SizedBox(height: isTablet ? 40.h : 30.h),

                          /// Divider with Text
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  height: 1.h,
                                  width: isTablet ? 150.w : 110.w,
                                  color: AppColors.grey_2,
                                ),
                              ),
                              Expanded(
                                child: CustomText(
                                  text: AppStrings.orSignInWith,
                                  fontSize: isTablet ? 16 : 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black,
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  height: 1.h,
                                  width: isTablet ? 150.w : 110.w,
                                  color: AppColors.grey_2,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: isTablet ? 40.h : 30.h),

                          /// Social Login Icons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomImage(imageSrc: AppIcons.apple, height: 32, width: 32),
                              SizedBox(width: isTablet ? 48.w : 32.w),
                              CustomImage(imageSrc: AppIcons.google, height: 32, width: 32),
                            ],
                          ),

                          const SizedBox(height: 20),

                          /// Sign-Up Prompt
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomText(
                                text: AppStrings.dontHaveAccount,
                                fontSize: isTablet ? 16 : 15,
                                fontWeight: FontWeight.w400,
                                color: AppColors.black,
                              ),
                              SizedBox(width: isTablet ? 12.w : 10.w),
                              GestureDetector(
                                onTap: () {
                                   Get.toNamed(AppRoutes.signUpScreen);
                                },
                                child: CustomText(
                                  text: AppStrings.singUpText,
                                  fontSize: isTablet ? 16 : 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.appColors,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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
}

