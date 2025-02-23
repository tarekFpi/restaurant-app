
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';


class ReservationCompleteScreen extends StatefulWidget {
  const ReservationCompleteScreen({super.key});

  @override
  State<ReservationCompleteScreen> createState() => _ReservationCompleteScreenState();
}

class _ReservationCompleteScreenState extends State<ReservationCompleteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomRoyelAppbar(leftIcon: true,titleName: "Reservation Complete",colors: Colors.black,iconColors: Colors.black),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Center(
                  child: Image.asset(
                    "assets/images/lustration.png",
                    fit: BoxFit.fill,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      // Reservation Complete Notification
                      CustomText(
                        text: "Reservation Complete",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),

                      SizedBox(height: 8),

                      // Description Text
                      Text(
                        'Etiam cras nec metus laoreet. Faucibus iaculis cras ut posuere.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.black54,fontWeight: FontWeight.w500),
                      ),

                      SizedBox(height: 32.h),



                    ],
                  ),
                )
              ],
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

                  Get.toNamed(AppRoutes.restaurantBookDetailsScreen);
                },
                title: "View Restaurant Booking",
                fontSize: 12.sp,
                fillColor: AppColors.appColors,
              ),

              SizedBox(
                height: 16.h,
              ),

              CustomButton(
                height: 60.h,
                onTap: () {
                  Get.toNamed(AppRoutes.homeScreen);
                },
                title: "Return to Home",
                fontSize: 12.sp,
                fillColor: AppColors.white,
                textColor: AppColors.appColors,
                isBorder: true,borderWidth: 1,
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
