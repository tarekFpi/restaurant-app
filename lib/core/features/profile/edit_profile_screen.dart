
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/features/profile/profile_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {

  final profile_controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Profile Informations888", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Obx(
          () {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                /// name Field
                CustomFormCard(
                  title: "Name",
                  hintText: "Name",
                  hasBackgroundColor: true,
                  controller: TextEditingController(),
                ),


                /// email Field
                CustomFormCard(
                  title: "Email address",
                  hintText: "Email",
                  hasBackgroundColor: true,
                  controller: TextEditingController(),
                ),

                /// phone number Field
                CustomFormCard(
                  title: "Phone number",
                  hintText: "phone",
                  hasBackgroundColor: true,
                  controller: TextEditingController(),
                ),


                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .start,
                  children: [

                    CustomText(
                      text:
                      "Gender:",
                      fontSize:
                      14,
                      color: AppColors
                          .appColors,
                      fontWeight:
                      FontWeight
                          .w600,
                    ),

                    Radio<bool>(
                      value:
                      false, // Value for "No"
                      fillColor:
                      WidgetStateColor.resolveWith((states) =>
                      AppColors.appColors),
                      groupValue: profile_controller
                          .genderStatues
                          .value,
                      onChanged:
                          (bool?
                      value) {
                            profile_controller
                            .genderStatues
                            .value = value!;
                      },
                    ),
                    const CustomText(
                      text:
                      "Male",
                      fontSize:
                      14,
                      color: AppColors
                          .black,
                      fontWeight:
                      FontWeight
                          .w600,
                    ),
                    Radio<bool>(
                      value:
                      true, // Value for "Yes"
                      fillColor:
                      WidgetStateColor.resolveWith((states) =>
                      AppColors.appColors),
                      groupValue: profile_controller
                          .genderStatues
                          .value,
                      onChanged:(bool? value) {
                        profile_controller
                            .genderStatues
                            .value = value!;
                      },
                    ),

                    const CustomText(
                      text:
                      "Female",
                      fontSize:
                      14,
                      color: AppColors
                          .black,
                      fontWeight:
                      FontWeight
                          .w600,
                    ),
                  ],
                ),

              ],
            ),
          );
        }
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: CustomButton(
              height:  60,
              onTap: () {
              },
              title: "Update",
              fontSize:14.sp,
              fillColor: AppColors.appColors,
            ),
          ),
        ],
      ),
    );
  }
}
