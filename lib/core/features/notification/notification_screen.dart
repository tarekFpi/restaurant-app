
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  final List<Map<String, String>> notifications = [
    {
      'title': 'Hotel Eliminate Galian has added new accommodation Table',
      'subtitle': '2 hours Ago',
      'date': 'Today',
      'icon': 'assets/images/user3.png', // Replace with an actual image asset
    },
    {
      'title': 'Hotel Eliminate Galian has added new accommodation Table',
      'subtitle': '2 hours Ago',
      'date': 'Today',
      'icon': 'assets/images/user3.png', // Replace with an actual image asset
    },
    {
      'title': 'Hotel Eliminate Galian has added new accommodation Table',
      'subtitle': '2 hours Ago',
      'date': 'Today',
      'icon': 'assets/images/user3.png', // Replace with an actual image asset
    },
    {
      'title': 'Hotel Eliminate Galian has added new accommodation Table',
      'subtitle': '2 hours Ago',
      'date': 'Yesterday',
      'icon': 'assets/images/user3.png',// Replace with an actual image asset
    },
    {
      'title': 'Hotel Eliminate Galian has added new accommodation Table',
      'subtitle': '2 hours Ago',
      'date': 'Today',
      'icon': 'assets/images/user3.png', // Replace with an actual image asset
    },
    {
      'title': 'Congratulations, you have successfully booked a table',
      'subtitle': '2 hours Ago',
      'date': 'Today',
      'icon': 'assets/images/user4.png',// Replace with an actual image asset
    },
  ];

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
          text: "Notification",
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
                height: 12.h,
              ),

              /// Search Bar
              CustomTextField(
                hintText: "search",
                fillColor: AppColors.neutral02,
                suffixIcon: Icon(Icons.search, color: AppColors.black_60),
              ),



              SizedBox(
                height: 16.h,
              ),

              Column(
                children: List.generate(notifications.length, (index){

                  final notification = notifications[index];
                  return NotificationTile(
                    title: notification['title']!,
                    subtitle: notification['subtitle']!,
                    date: notification['date']!,
                    icon: notification['icon']!,
                  );
                }),
              ),
            ],
          ),
        ),
      ),

    );
  }
}

class NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final String icon;

  const NotificationTile({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.grey_3,
              backgroundImage: AssetImage(icon),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
            Text(
              date,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}