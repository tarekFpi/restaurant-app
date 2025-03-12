import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_tab_selected/custom_tab_single_text.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/components/nav_bar/adminstrator_navbar.dart';
import 'package:restaurant_booking/core/features/admin/home/controller/admin_controller.dart';

import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {

  final adminController = Get.put(AdminController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        leading: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(6.0),
              child: GestureDetector(
                  onTap: (){
                    Get.back();
                  },
                  child: Icon(Icons.arrow_back_rounded,color: Colors.black,)),
            );
          },
        ),
        title: CustomText(
          text: "Ostuni restaurant",
          fontSize: 24.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.appColors,
        ),
        actions: [

          IconButton(
            onPressed: () {

            },
            icon: Padding(
              padding: const EdgeInsets.only(right: 12),
              child:Icon(Icons.search),
            ),
          )
        ],
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Obx(
            () {
              return Column(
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

                  const SizedBox(height: 20,),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: CustomTabSingleText(
                       fontSize: 12.sp,
                        tabs: adminController.adminstratiorNameList,
                        selectedIndex: adminController.currentIndex.value,
                        onTabSelected: (value) {
                          adminController.currentIndex.value = value;
                          setState(() {});
                        },
                        selectedColor: AppColors.appColors,
                        unselectedColor: AppColors.grey_1
                    ),
                  ),

                  if(adminController.currentIndex.value==0)
                    currentReservation(),

                  if(adminController.currentIndex.value==1)
                    resentCancellation(),

                  if(adminController.currentIndex.value==2)
                    re_scheduleRequest()
                ],
              );
            }
          ),
        ),
      ),
      bottomNavigationBar: AdminstratorNavbar(currentIndex: 0),
    );
  }

  Widget currentReservation() {

    List<Map<String, String>> bookings = List.generate(4, (index) => {
      "image": "assets/images/recipe.png",
      "title": "Italian Food",
      "date": "Mon, 7 June",
      "time": "09:40 AM",
      "people": "2",
    });

    return ListView.builder(
      shrinkWrap: true, // Forces ListView to take only required space
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(8),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        return _currentReservationCard(bookings[index]);
      },
    );
  }

  Widget _currentReservationCard(Map<String, String> booking) {
    return InkWell(
      onTap: (){

      /*  // adding some properties
        showModalBottomSheet(
          context: context,
          isDismissible: false,
          //background color for modal bottom screen
          backgroundColor: Colors.white,
          //elevates modal bottom screen
          elevation: 10,
          // gives rounded corner to modal bottom screen
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          builder: (BuildContext context) {
            // UDE : SizedBox instead of Container for whitespaces
            return SizedBox(
              height: MediaQuery.sizeOf(context).height/2,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[

                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              const Text(
                                'Menu Details',
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                              ),

                              InkWell(
                                  onTap: (){
                                    Navigator.pop(context);
                                  },
                                  child: Icon(Icons.clear,size: 32,))
                            ],
                          ),
                          const SizedBox(height: 20),
                          // image
                          Image.asset("assets/images/recipe.png",fit: BoxFit.fill ,height: 200.h,width: double.infinity,),

                          SizedBox(
                            height: 8.h,
                          ),
                          // Add Debit Card Option
                          CustomText(
                            text: "Ostuni Restaurant",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          CustomText(
                            text: "Are you searching for the most trendy restaurant recipes in the world? If so, you're in the right place! Today, we’re sharing the top 10 best restaurant recipes list that will take your culinary skills to the next level. These recipes combine unique flavors and ingredients to create unforgettable dishes that will leave your guests impressing for more.",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                            maxLines: 5,
                            textAlign: TextAlign.start,
                          ),


                        ],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );*/
      },
      child: Card(
        color: Colors.white,
        elevation: 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              // Restaurant Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  booking["image"]!,
                  width: 120.w,
                  height: 130.h,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(width: 12),

              ///Booking Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        ///Title
                        Text(booking["title"]!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

                      ],
                    ),

                    SizedBox(height: 5),
                    ///Date & Time
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["date"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["time"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),

                    SizedBox(height: 4),

                    ///People Count
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.userGroup, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["people"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),

                    SizedBox(height: 8.sp),

                    ///Buttons
                    Row(
                      children: [

                        /// Cancel Button
                        Expanded(
                          child: CustomButton(
                            height: 30.h,
                            width: 100.w,
                            onTap: () {

                            },
                            title: "Cancel",
                            fontSize: 12.sp,
                            fillColor: AppColors.white,
                            textColor: AppColors.appColors,
                            isBorder: true,borderWidth: 1,
                          ),
                        ),

                        SizedBox(width: 8.w),

                        Expanded(
                          child: CustomButton(
                            height: 30.h,
                            width: 100.w,
                            onTap: () {
                              ///Get.toNamed(AppRoutes.reScheduleScreen);
                            },
                            title: "Accept",
                            fontSize:  10.sp,
                            fillColor: AppColors.appColors,

                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }

///Recent Cancellations
  Widget resentCancellation() {

    List<Map<String, String>> bookings = List.generate(4, (index) => {
      "image": "assets/images/recipe.png",
      "title": "Italian Food",
      "date": "Mon, 7 June",
      "time": "09:40 AM",
      "people": "2",
    });

    return ListView.builder(
      shrinkWrap: true, // Forces ListView to take only required space
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(8),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        return resentCancellationCard(bookings[index]);
      },
    );
  }

  Widget resentCancellationCard(Map<String, String> booking) {
    return InkWell(
      onTap: (){


      },
      child: Card(
        color: Colors.white,
        elevation: 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              // Restaurant Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  booking["image"]!,
                  width: 120.w,
                  height: 130.h,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(width: 12),

              ///Booking Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        ///Title
                        Text(booking["title"]!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

                      ],
                    ),

                    SizedBox(height: 5),
                    ///Date & Time
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["date"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["time"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),

                    SizedBox(height: 4),

                    ///People Count
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.userGroup, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["people"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),

                    SizedBox(height: 8.sp),

                    ///Buttons
                    Row(
                      children: [

                        /// Cancel Button
                        CustomButton(
                          height: 30.h,
                          width: 100.w,
                          onTap: () {

                          },
                          title: "Cancel",
                          fontSize: 12.sp,
                          fillColor: AppColors.appColors,
                          isBorder: true,borderWidth: 1,
                        ),


                      ],
                    ),
                  ],
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }

  ///Re-Schedule Request
  Widget re_scheduleRequest() {

    List<Map<String, String>> bookings = List.generate(4, (index) => {
      "image": "assets/images/recipe.png",
      "title": "Italian Food",
      "date": "Mon, 7 June",
      "time": "09:40 AM",
      "people": "2",
    });

    return ListView.builder(
      shrinkWrap: true, // Forces ListView to take only required space
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(8),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        return re_scheduleRequestCard(bookings[index]);
      },
    );
  }

  Widget re_scheduleRequestCard(Map<String, String> booking) {
    return InkWell(
      onTap: (){


      },
      child: Card(
        color: Colors.white,
        elevation: 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              // Restaurant Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  booking["image"]!,
                  width: 120.w,
                  height: 130.h,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(width: 12),

              ///Booking Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        ///Title
                        Text(booking["title"]!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),

                    SizedBox(height: 5),
                    ///Date & Time
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["date"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["time"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),

                    SizedBox(height: 4),

                    ///People Count
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.userGroup, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text(booking["people"]!, style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),

                    SizedBox(height: 8.sp),

                    ///Buttons
                    Row(
                      children: [

                        /// Cancel Button
                        Expanded(
                          child: CustomButton(
                            height: 30.h,
                            width: 100.w,
                            onTap: () {

                            },
                            title: "Cancel",
                            fontSize: 12.sp,
                            fillColor: AppColors.white,
                            textColor: AppColors.appColors,
                            isBorder: true,borderWidth: 1,
                          ),
                        ),

                        SizedBox(width: 8.w),

                       /// accept Button
                        Expanded(
                          child: CustomButton(
                            height: 30.h,
                            width: 100.w,
                            onTap: () {
                              ///Get.toNamed(AppRoutes.reScheduleScreen);
                            },
                            title: "Accept",
                            fontSize:  10.sp,
                            fillColor: AppColors.appColors,

                          ),
                        ),

                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
