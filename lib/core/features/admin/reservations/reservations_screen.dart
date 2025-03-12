
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/components/nav_bar/adminstrator_navbar.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';

class ReservationsScreen extends StatefulWidget {
  const ReservationsScreen({super.key});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends State<ReservationsScreen> {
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
          text: "Reservations",
          fontSize: 24.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.black,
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 16.h,
              ),

              reservationsList()
            ],
          ),
        ),
      ),
      bottomNavigationBar: AdminstratorNavbar(currentIndex: 1),
    );
  }

  ///RReservations
  Widget reservationsList() {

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
        return reservationsCard(bookings[index]);
      },
    );
  }

  Widget reservationsCard(Map<String, String> booking) {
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

}
