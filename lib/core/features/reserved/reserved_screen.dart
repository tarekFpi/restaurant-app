import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_netwrok_image/custom_network_image.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_tab_selected/custom_tab_single_text.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/components/nav_bar/nav_bar.dart';
import 'package:restaurant_booking/core/features/reserved/controller/reserved_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_const/app_const.dart';
import 'package:restaurant_booking/core/utils/app_icons/app_icons.dart';
import 'package:restaurant_booking/core/utils/app_images/app_images.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_booking/core/utils/widgets/home_side_drawer.dart';
import 'package:get/get.dart';



class ReservedScreen extends StatefulWidget {
  const ReservedScreen({super.key});

  @override
  State<ReservedScreen> createState() => _ReservedScreenState();
}

class _ReservedScreenState extends State<ReservedScreen> {

  final  reservedController = Get.put(ReservedController());

  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(builder: (context,constraints){

      final isTablet = constraints.maxWidth > 600;

      return Scaffold(
        appBar: CustomRoyelAppbar(titleName: "My Bookings",colors: Colors.black,leftIcon: false,),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Obx(
               () {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    ///booking Tab Bar
                    CustomTabSingleText(
                      fontSize: isTablet?24:16,
                      tabs: reservedController.nameList,
                      selectedIndex: reservedController.currentIndex.value,
                      onTabSelected: (value) {
                        reservedController.currentIndex.value = value;
                      },
                      selectedColor: AppColors.appColors,
                      unselectedColor: AppColors.black_80,
                    ),

                   if(reservedController.currentIndex==0)
                     _buildBookingsList(),


                    if(reservedController.currentIndex==1)
                      _buildBookingsPastList()
                  ],
                );
              }
            ),
          ),
        ),
        bottomNavigationBar: NavBar(currentIndex: 2),
      );
    });


  }


  Widget _buildBookingsList() {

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
        return _buildBookingCard(bookings[index]);
      },
    );
  }

  Widget _buildBookingCard(Map<String, String> booking) {
    return InkWell(
      onTap: (){
     //  Get.toNamed(AppRoutes.reScheduleScreen);

        // adding some properties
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
        );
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

                        ///Notification Bell Icon
                        CircleAvatar(
                            backgroundColor: AppColors.grey06,
                            child: GestureDetector(
                                 onTap: (){

                                   Get.toNamed(AppRoutes.navigateScreen);
                                 },
                                child: Icon(Icons.location_pin,size: 24, color: Colors.red))),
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
                              Get.toNamed(AppRoutes.reScheduleScreen);
                            },
                            title: "Re-Schedule",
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


  Widget _buildBookingsPastList() {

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
        return _buildBookingPast(bookings[index]);
      },
    );
  }

  Widget _buildBookingPast(Map<String, String> booking) {
    return Card(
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

                    ///star Icon
                     Row(
                       children: [
                         Icon(Icons.star, color: Colors.yellow),
                         Text(" 4.7", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                       ],
                     )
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
                            Get.toNamed(AppRoutes.bookingScreen);
                          },
                          title: "Re-Book",
                          fontSize: 12.sp,
                          fillColor: AppColors.black_04,
                        ),
                      ),

                      SizedBox(width: 8.w),

                      Expanded(
                        child: CustomButton(
                          height: 30.h,
                          width: 100.w,
                          onTap: () {
                            Get.toNamed(AppRoutes.writeReviewScreen);
                          },
                          title: "Write Review",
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
    );
  }

}
