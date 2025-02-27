import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/nav_bar/nav_bar.dart';
import 'package:restaurant_booking/core/features/reserved/controller/reserved_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';


class MyBookingScreen extends StatefulWidget {
  const MyBookingScreen({super.key});

  @override
  State<MyBookingScreen> createState() => _MyBookingScreenState();
}

class _MyBookingScreenState extends State<MyBookingScreen> {

  final  reservedController = Get.put(ReservedController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: CustomRoyelAppbar(titleName: "My Bookings",colors: Colors.black,leftIcon: true,
        iconColors: Colors.black,),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _buildBookingsPastList()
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
                          onTap: () { //WriteReviewScreen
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
