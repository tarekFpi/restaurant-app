
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReservationRequestScreen extends StatefulWidget {
  const ReservationRequestScreen({super.key});

  @override
  State<ReservationRequestScreen> createState() => _ReservationRequestScreenState();
}

class _ReservationRequestScreenState extends State<ReservationRequestScreen> {

  DateTime _selectedDate = DateTime.now();
  String _selectedTime = '09:40 AM';
  int _numberOfGuests = 2;

  // Function to handle date change
  void _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Function to handle time selection
  void _selectTime(String time) {
    setState(() {
      _selectedTime = time;
    });
  }

  // Function to adjust number of guests
  void _adjustGuests(int change) {
    setState(() {
      _numberOfGuests += change;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isTablet = constraints.maxWidth > 600;
      return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            scrolledUnderElevation: 0,
            leading: Builder(
              builder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.black,
                      )),
                );
              },
            ),
            title: Row(
              children: [

                CustomText(
                  text: "Reservation Details",
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                )
              ],
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? 24 : 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Calendar Section
                          Row(
                            children: [
                              Icon(Icons.calendar_today, color: Colors.black),
                              SizedBox(width: 8),
                              Text(
                                'Mon, 7 June',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          // Divider
                          Container(
                            width: 1,
                            height: 30,
                            color: Colors.grey,
                          ),
                          // Time Section
                          Row(
                            children: [
                              Icon(Icons.access_time, color: Colors.black),
                              SizedBox(width: 8),
                              Text(
                                '09:40 AM',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          ///Divider
                          Container(
                            width: 1,
                            height: 30,
                            color: Colors.grey,
                          ),
                          ///Guests Section
                          Row(
                            children: [
                              Icon(Icons.people, color: Colors.black),
                              SizedBox(width: 8),
                              Text(
                                '2',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Select Date Section
                        Text('Select Date', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.arrow_left),
                              onPressed: () {
                                setState(() {
                                  _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
                                });
                              },
                            ),
                            Text(
                              DateFormat.yMMMM().format(_selectedDate),
                              style: TextStyle(fontSize: 16),
                            ),
                            IconButton(
                              icon: Icon(Icons.arrow_right),
                              onPressed: () {
                                setState(() {
                                  _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);
                                });
                              },
                            ),
                          ],
                        ),

                        SizedBox(height: 8.h),

                        GridView.builder(
                          itemCount: 31,
                          shrinkWrap: true,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7, // 7 days per week
                          ),
                          itemBuilder: (context, index) {
                            final day = index + 1;
                            return Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month, day);
                                    });
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    // margin: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: _selectedDate.day == day ? Colors.red : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '$day',
                                      style: TextStyle(color: _selectedDate.day == day ? Colors.white : Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        SizedBox(height: 16.h),

                        Text('Select', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8.h),

                        Row(
                          children: [

                            Container(
                              width: 100.w,
                              height: 30.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.appColors,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text("Indoor", style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              )),
                            ),

                            SizedBox(width: 8.w),

                            Container(
                              width: 100.w,
                              height: 30.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.black_60,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text("Outdoor", style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              )),
                            ),
                          ],
                        ),

                        SizedBox(height: 16.h),
                        Text('Select Time', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),

                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(6, (index){
                              return  Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child:  Container(
                                  width: 100.w,
                                  height: 30.h,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColors.appColors,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text("09:40 PM", style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  )),
                                ),
                              );
                            }),
                          ),
                        ),

                        SizedBox(
                          height: 8.h,
                        ),
                        // Number of Guests Section
                        Text('Number of Guests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Text('Guests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                            Row(
                              children: [

                                IconButton(
                                  icon: Icon(Icons.remove_circle_outline,size: 24,),
                                  onPressed: () => _adjustGuests(-1),
                                ),
                                Text('$_numberOfGuests', style: TextStyle(fontSize: 18)),
                                IconButton(
                                  icon: Icon(Icons.add_circle_outline,size: 24),
                                  onPressed: () => _adjustGuests(1),
                                ),
                              ],
                            ),
                          ],
                        ),

                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                CustomButton(
                  height: isTablet?70:60,
                  onTap: () {

                    Get.toNamed(AppRoutes.reScheduleRequestScreen);

                  },
                  title: "Request",
                  fontSize: isTablet ? 16 : 14,
                  fillColor: AppColors.appColors,
                ),
                SizedBox(
                  height: 16.h,
                )
              ],
            ),
          )
      );
    });
  }
}
