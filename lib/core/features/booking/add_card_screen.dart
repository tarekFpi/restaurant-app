
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:restaurant_booking/core/components/custom_image/custom_image.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomRoyelAppbar(leftIcon: true,titleName: "Add New Card",colors: Colors.black,iconColors: Colors.black,),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Center(
                  child: Image.asset(
                    "assets/images/cardImage.png",
                    fit: BoxFit.fill,
                  ),
                ),

                SizedBox(
                  height: 12.h,
                ),
                /// Card Number
                CustomFormCard(
                  titleColor: Colors.black,
                  title: "Card Number",
                  hintText: "Card Number",
                  controller: TextEditingController(),
                ),

                SizedBox(
                  height: 8.h,
                ),
                /// Card Number
                CustomFormCard(
                  titleColor: Colors.black,
                  title: "Card Holder Name",
                  hintText: "Card Holder Name",

                  controller: TextEditingController(),
                ),

                SizedBox(
                  height: 8.h,
                ),
                Row(
                  children: [

                    /// Card Number
                    Expanded(
                      child: CustomFormCard(
                        titleColor: Colors.black,
                        title: "MM/YY",
                        hintText: "MM/YY",
                        controller: TextEditingController(),
                      ),
                    ),

                    SizedBox(
                      width: 12.w,
                    ),
                    /// Card Number
                    Expanded(
                      child: CustomFormCard(
                        titleColor: Colors.black,
                        title: "CVV",
                        hintText: "CVV",
                        controller: TextEditingController(),
                      ),
                    ),
                  ],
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

                 Get.toNamed(AppRoutes.reservationCompleteScreen);
                },
                title: "Add Card",
                fontSize:   14,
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
