
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/nav_bar/adminstrator_navbar.dart';
import 'package:restaurant_booking/core/components/nav_bar/nav_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/utils/app_images/app_images.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen> {

  final List<Map<String, dynamic>> menuItems = [
    {"icon": Icons.person, "title": "Your profile"},
    {"icon": Icons.calendar_today_outlined, "title": "Restaurant Info"},
    {"icon": FontAwesomeIcons.earthAmericas, "title": "Restaurant Earning"},
    {"icon": Icons.reviews, "title": "Restaurant Reviews"},
    {"icon": Icons.language, "title": "Language"},
    {"icon": Icons.delete_forever, "title": "Delete account"},
    {"icon": Icons.logout, "title": "Log out"},
  ];


  final storage = GetStorage();

  int selectedRadio = 0;

  String status = "";

  void languageDialog() {
    showDialog<void>(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.all(8),
          contentPadding: const EdgeInsets.all(8),
           title: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [

               Text("Language Change",style: TextStyle(fontSize: 22.sp,color: AppColors.appColors,fontWeight: FontWeight.bold),),

               IconButton(
                   onPressed: () {
                     Navigator.of(context).pop();
                   },
                   icon: Icon(Icons.close,size: 32,))
             ],
           ),
           content: SizedBox(
            width: MediaQuery.sizeOf(context).width,
            height: 200.h,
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
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Profile Informations", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [

              Image.asset("assets/images/icon_app.png",height: 50,width: 50,),

              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: menuItems.length,
                separatorBuilder: (context, index) => Divider(color: Colors.grey[300]),
                itemBuilder: (context, index) {
                  return ListTile(

                    leading: Icon(menuItems[index]["icon"], color: Colors.red),
                    title: Text(menuItems[index]["title"], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
                    onTap: () {
                      ///Handle navigation for each item

                      if(index==0){
                        Get.toNamed(AppRoutes.editProfileScreen);
                      }
                      if(index==1){
                        Get.toNamed(AppRoutes.socialmediaScreen);
                      }

                      if(index==2){
                        Get.toNamed(AppRoutes.faqsScreen);
                      }

                      if(index==3){

                        languageDialog();
                      }

                      if(index==4){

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
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AdminstratorNavbar(currentIndex: 2),
    );
  }
}
