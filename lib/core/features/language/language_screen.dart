
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/components/nav_bar/nav_bar.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_icons/app_icons.dart';
import 'package:restaurant_booking/core/utils/app_images/app_images.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {

  final storage = GetStorage();

  int selectedRadio = 0;

  String status = "";

  void languageDialog() {
    showDialog<void>(
        context: context,
        builder: (BuildContext context) => Directionality(
          textDirection: TextDirection.ltr,
          child: AlertDialog(
            backgroundColor: Colors.white,
           insetPadding: const EdgeInsets.all(8),
             contentPadding: const EdgeInsets.all(8),
            content: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                        right: -10,
                        top: 0,
                        child: IconButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            icon: Icon(Icons.close))),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      //   width: 300.w,
                      //  height: 200.h,
                      margin: EdgeInsets.only(top: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RadioListTile(
                            title: Text("Arabic"),
                            value: "Arb",
                            groupValue: status,
                            onChanged: (value) {
                            /*  setState(() {
                                status = value!;
                                Get.updateLocale(Locale('ar', 'AE'));

                                storage.write("key", "ar");
                                Navigator.of(context).pop();
                              });*/
                            },
                          ),
                          RadioListTile(
                            title: Text("English"),
                            value: "English",
                            groupValue: status,
                            onChanged: (value) {
                              setState(() {
                                status = value!;
                                Get.updateLocale(Locale('en', 'US'));
                                storage.write("key", "en");
                                Navigator.of(context).pop();
                              });
                            },
                          ),
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(titleName: "Language",),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30),
        child: Column(
          children: [
            ///================== language ===================//
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                   languageDialog();
                  },
                  child: Row(
                    children: [
                      Icon(Icons.language),
                      SizedBox(
                        width: 10.w,
                      ),
                      CustomText(
                        text: "Language",
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black_80,
                      ),
                    ],
                  ),
                ),
                CustomText(
                  text: "English",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black_80,
                ),
              ],
            ),
            SizedBox(
              height: 15.h,
            ),
            Container(
              height: 1.h,
              width: MediaQuery.sizeOf(context).width,
              color: AppColors.neutral02,
            ),



          ],
        ),
      ),
    );
  }
}
