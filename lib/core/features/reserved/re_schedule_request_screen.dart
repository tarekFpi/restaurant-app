 import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
 import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:get/get.dart';

class ReScheduleRequestScreen extends StatefulWidget {
  const ReScheduleRequestScreen({super.key});

  @override
  State<ReScheduleRequestScreen> createState() => _ReScheduleRequestScreenState();
}

class _ReScheduleRequestScreenState extends State<ReScheduleRequestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomRoyelAppbar(leftIcon: true,titleName: "Re-Schedule Request",colors: Colors.black,
          iconColors: Colors.black,fontSize: 18.sp,),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 4.h,
                        ),
                        Center(
                          child: Image.asset(
                            'assets/images/request.png', // Replace with your image path
                            fit: BoxFit.cover,
                            height: 200.h,
                          ),
                        ),

                        CustomText(
                          text: "Re-Schedule Request SuccessFull.",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black_80,
                          bottom: 8.h,
                        ),

                        CustomText(
                          text: "Etiam cras nec metus laoreet. Faucibus iaculis cras ut posuere.",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black_02,
                          maxLines: 3,
                        ),
                      ],
                    ),
                  )

                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              CustomButton(
                height: 60.h,
                onTap: () {
                  Get.toNamed(AppRoutes.homeScreen);
                },
                title: "Go to home",
                fontSize: 14,
                fillColor: AppColors.appColors,
              ),

              SizedBox(
                height: 16.h,
              )
            ],
          ),
        )
    );
  }
}
