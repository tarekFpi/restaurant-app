
import 'package:fluentui_icons/fluentui_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_netwrok_image/custom_network_image.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/helper/shared_prefe/shared_prefe.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_const/app_const.dart';
import 'package:restaurant_booking/core/utils/app_icons/app_icons.dart';
import 'package:restaurant_booking/core/utils/app_images/app_images.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';


class HomeSideDrawer extends StatefulWidget {
  const HomeSideDrawer({super.key});

  @override
  State<HomeSideDrawer> createState() => _HomeSideDrawerState();
}

class _HomeSideDrawerState extends State<HomeSideDrawer> {

  final storage = GetStorage();

  String status = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (storage.read("status") != null) {
      status = storage.read("status");
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context,constraints){

      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(8.r), bottomRight: Radius.circular(8.r)),
          color: AppColors.white,
        ),
        width: MediaQuery.of(context).size.width / 1.3,
        child: Column(
          children: [

            SizedBox(
              height: 42.h,
            ),

            ///================================ APP LOGO ==============================///
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomNetworkImage(
                  imageUrl: AppConstants.profileImage,
                  height:80,
                  width: 80,
                  boxShape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 2),
                ),
                SizedBox(
                  height: 12,
                ),
                CustomText(
                  text: "Mehedi Hasan Tarek",
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),

            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [

                Padding(
                  padding: EdgeInsets.only(left: 12.w, right: 12.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [


                      ///====================== My Profile  ======================>
                      ListTile(
                          title: CustomText(
                            color: AppColors.black_80,
                            text: "Review",
                            fontSize: 14,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w400,
                          ),
                          leading: SvgPicture.asset(
                            AppIcons.profile,
                            height: 24.h,
                            width: 24.w,
                          ),
                          focusColor: Colors.white30,
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {
                            Navigator.pop(context);
                           Get.toNamed(AppRoutes.reviewScreen);
                          }
                      ),

                      /// Divider to separate item
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),


                      SizedBox(
                        height: 8.h,
                      ),

                      ///====================== Favourites ======================>
                      ListTile(
                          title: CustomText(
                            color: AppColors.black_80,
                            text: "Favourites",
                            fontSize: 14,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w400,
                          ),
                          leading: Icon(Icons.favorite),
                          focusColor: Colors.white30,
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {
                            Navigator.pop(context);
                            Get.toNamed(AppRoutes.favouritesScreen);
                          }
                      ),

                      /// Divider to separate item
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),


                      /// Divider to separate item
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),

                      SizedBox(
                        height: 8.h,
                      ),

                      ///====================== aboutUs ======================>
                      ListTile(
                          title: CustomText(
                            color: AppColors.black_80,
                            text: "About Us",
                            fontSize: 14,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w400,
                          ),
                          leading: Icon(Icons.info_outline),
                          focusColor: Colors.white30,
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {
                            Navigator.pop(context);
                           Get.toNamed(AppRoutes.aboutUSScreen);
                          }
                      ),
                      /// Divider to separate item
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),

                      SizedBox(
                        height: 8.h,
                      ),

                      ///====================== privacyPolicy ======================>
                      ListTile(
                          title: CustomText(
                            color: AppColors.black_80,
                            text: "Privacy Policy",
                            fontSize: 14,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w400,
                          ),
                          leading: Icon(Icons.info_outline),
                          focusColor: Colors.white30,
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {
                            Navigator.pop(context);
                            Get.toNamed(AppRoutes.privacypolicyScreen);
                          }
                      ),
                      /// Divider to separate item
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),
                      SizedBox(
                        height: 8.h,
                      ),

                      ///====================== termsAndConditions ======================>
                      ListTile(
                          title: CustomText(
                            color: AppColors.black_80,
                            text: "Terms Conditions",
                            fontSize: 14,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w400,
                          ),
                          leading: Icon(Icons.task_rounded),
                          focusColor: Colors.white30,
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {
                            Navigator.pop(context);
                            Get.toNamed(AppRoutes.termsConditionsScreen);
                          }
                      ),

                      /// Divider to separate item
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),
                      SizedBox(
                        height: 8.h,
                      ),


                      ///====================== Log Out======================>
                      ListTile(
                          title: CustomText(
                            color: AppColors.black_80,
                            text: "Log Out".tr,
                            fontSize: 14,
                            textAlign: TextAlign.start,
                            fontWeight: FontWeight.w400,
                          ),
                          leading: Icon(Icons.logout),
                          focusColor: Colors.white30,
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {

                            showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                backgroundColor: Colors.white,
                                insetPadding: EdgeInsets.all(8),
                                contentPadding: EdgeInsets.all(8),
                                title: SizedBox(),
                                content: SizedBox(
                                  width: MediaQuery.sizeOf(context).width,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [

                                        Image.asset(AppImages.remove),

                                        CustomText(
                                          text:"Are You Sure?",
                                          fontSize: 22.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.black_80,
                                        ),

                                        CustomText(
                                          text:"Do you want to log out ?",
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.black_80,
                                        ),

                                        SizedBox(
                                          height: 8.h,
                                        ),

                                        CustomButton(onTap: (){
                                          Navigator.of(context).pop();
                                          Get.toNamed(AppRoutes.loginScreen);
                                          SharePrefsHelper.remove(AppConstants.bearerToken);
                                        },title:"Yes",height: 45.h,fontSize: 12.sp,fillColor: AppColors.appColors),

                                        SizedBox(
                                          height: 12.h,
                                        ),
                                        CustomButton(onTap: (){
                                          Navigator.of(context).pop();
                                        },title:"NO",height:45.h,
                                          fontSize: 12.sp,
                                          fillColor: AppColors.white,
                                          textColor: AppColors.appColors,
                                          isBorder: true,borderWidth: 1,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );

                          }
                      ),
                      /// Divider to separate item
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),

                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget customRow(
      {
        required String title,
        IconData? icon,
        required bool isTablet,
        String? imageSrc,
        required VoidCallback onTap}) =>
      GestureDetector(
        onTap: () {
          onTap();
        },
        child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ///Icon(icon,color: AppColors.black_50,),
                    icon != null
                        ? Icon(
                      icon,
                      color: AppColors.black,
                      size: isTablet ?42:24,
                    )
                        : SvgPicture.asset(
                      imageSrc ?? "",
                      height: 20,
                      width: 20,
                    ),

                    CustomText(
                      color: AppColors.black_80,
                      left: 16.w,
                      text: title,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                )
              ],
            )),
      );
}