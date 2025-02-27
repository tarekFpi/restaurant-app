
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/features/profile/profile_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {

  final profile_controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(titleName: "Faqs",colors: Colors.black,leftIcon: true,
        iconColors: Colors.black,),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(
                height: 12.h,
              ),

              /// Search Bar
              CustomTextField(
                hintText: "search",
                fillColor: AppColors.neutral02,
                suffixIcon: Icon(Icons.search, color: AppColors.black_60),
              ),

              SizedBox(
                height: 8.h,
              ),
              Column(children: List.generate(6, (index) {

                return Card(
                  color: Colors.white,
                  elevation: 0.2,
                  child: ExpansionTile(
                    shape: Border(),
                    title: Text("Lorem ipsum dolor sit amet"),

                    children: [

                      Container(
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: AppColors.grey_3.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              CustomText(
                                textAlign: TextAlign.start,
                                text: "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.",
                                maxLines: 4,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),

                            ],
                          ),
                        ),
                      )

                    ],
                  ),
                );
              })
              )
            ],
          ),
        ),
      ),

    );
  }
}
