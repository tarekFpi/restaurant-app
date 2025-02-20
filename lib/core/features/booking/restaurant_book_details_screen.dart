import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_from_card/custom_from_card.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';


class RestaurantBookDetailsScreen extends StatefulWidget {
  const RestaurantBookDetailsScreen({super.key});

  @override
  State<RestaurantBookDetailsScreen> createState() => _RestaurantBookDetailsScreenState();
}

class _RestaurantBookDetailsScreenState extends State<RestaurantBookDetailsScreen> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: CustomRoyelAppbar(leftIcon: true,titleName: "Booking Details",colors: Colors.black,iconColors: Colors.black),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [

                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              'assets/images/restudent.png', // Replace with your image path
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                'Ostuni Restaurant',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Ostuni BR, Italy',
                                style: TextStyle(color: Colors.grey),
                              ),

                              Text.rich(
                                TextSpan(
                                  text: '\$120 ',
                                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold,color: AppColors.appColors),
                                  children: [
                                    TextSpan(
                                      text: '/night',
                                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400, color: Colors.black),
                                    ),

                                  ],
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Colors.orange,
                              ),
                              Text('4.7'),
                            ],
                          ),
                        ],
                      ),

                      SizedBox(
                        height: 16.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          CustomText(
                            text: "Location",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black_80,
                          ),

                          CustomText(
                            text: "Open Map",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.appColors,
                          ),
                        ],
                      ),

                      SizedBox(
                        height: 12.h,
                      ),
                      Image.asset(
                        'assets/images/restMap.png', // Replace with your image path
                        fit: BoxFit.fill,
                        width: double.infinity,
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your Booking',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          SizedBox(height: 10),
                          _buildBookingRow(Icons.calendar_today, 'Dates', '12 - 14 Nov 2024'),
                          SizedBox(
                            height: 8.h,
                          ),
                          _buildBookingRow(Icons.person, 'Guest', '2 Guests'),
                          SizedBox(
                            height: 8.h,
                          ),
                          _buildBookingRow(Icons.table_bar, 'Table type', 'Classic 2'),
                          SizedBox(
                            height: 8.h,
                          ),
                          _buildBookingRow(Icons.phone, 'Phone', '+290 0921031193'),

                          Container(
                              width: MediaQuery.sizeOf(context).width,
                              child: Text("-----------------------------------------------",style: TextStyle(color: AppColors.grey_3,fontWeight: FontWeight.bold,fontSize: 14.sp),)),


                        ],
                      )
                    ],
                  ),
                )

                ],
              ),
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
                },
                title: "View Restaurant Booking",
                fontSize: 12.sp,
                fillColor: AppColors.appColors,
              ),

              SizedBox(
                height: 16.h,
              ),

              CustomButton(
                height: 60.h,
                onTap: () {
                },
                title: "Return to Home",
                fontSize: 12.sp,
                fillColor: AppColors.white,
                textColor: AppColors.appColors,
                isBorder: true,borderWidth: 1,
              ),
              SizedBox(
                height: 16.h,
              )
            ],
          ),
        )
    );
  }

  Widget _buildBookingRow(IconData icon, String title, String value) {
    return Container(

      child: Row(
        children: [
          Icon(icon, color: Colors.black),
          SizedBox(width: 8),
          Text(
            '$title: ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
        ],
      ),
    );
  }
}
