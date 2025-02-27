import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_netwrok_image/custom_network_image.dart';
import 'package:restaurant_booking/core/components/custom_tab_selected/custom_tab_single_text.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/features/booking/booking_controller.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:restaurant_booking/core/utils/app_const/app_const.dart';
import 'package:restaurant_booking/core/utils/app_images/app_images.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final bookingController = Get.put(BookingController());

  // Function to launch the call action
/*  _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }*/

  List<Map<String, String>> restaurantList = [
    {"image": "assets/images/recipe1.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
    {"image": "assets/images/recipe1.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
    {"image": "assets/images/recipe1.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
    {"image": "assets/images/recipe.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
    {"image": "assets/images/recipe1.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
    {"image": "assets/images/recipe.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
  ];

  final List<Map<String, dynamic>> categories = [
    {
      "title": "AMERICAN",
      "items": [
        {"name": "Chicken burger", "price": 20.00, "rating": 3.8, "image": "assets/images/recipe1.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe1.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe1.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe1.png"},
      ],
    },
    {
      "title": "MEXICAN",
      "items": [
        {"name": "Chicken burger", "price": 20.00, "rating": 3.8, "image": "assets/images/recipe.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe1.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe1.png"},
      ],
    },

    { ///Lunch Special
      "title": "LUNCH SPECIAL",
      "items": [
        {"name": "Chicken burger", "price": 20.00, "rating": 3.8, "image": "assets/images/recipe1.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe1.png"},
        {"name": "Cheese burger", "price": 15.00, "rating": 4.5, "image": "assets/images/recipe.png"},
      ],
    }
  ];



  bool _isExpanded = false;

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
          title: CustomText(
            text: "Unionist Restaurant",
            fontSize: 24.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 12.h,
                  ),

                  Container(
                    width: double.infinity, // Define width of the container
                    height: 200, // Define height of the container
                    decoration: BoxDecoration(
                      borderRadius:BorderRadius.circular(10),
                      // Rounded corners
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: Offset(0, 5), // Shadow position
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/banner.jpeg', // Path to your image asset
                        fit: BoxFit
                            .cover, // Ensures the image covers the container
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 16.h,
                  ),

                  /// restaurant Tab Bar
                  CustomTabSingleText(
                    fontSize: isTablet ? 24 : 16,
                    tabs: bookingController.nameList,
                    selectedIndex: bookingController.booking_currentIndex.value,
                    onTabSelected: (value) {
                      bookingController.booking_currentIndex.value = value;

                      ///  setState(() {});
                    },
                    selectedColor: AppColors.appColors,
                    unselectedColor: AppColors.grey_1,
                  ),

                  SizedBox(
                    height: 12.h,
                  ),
                 if(bookingController.booking_currentIndex.value==0)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Restaurant Name, Rating, and Location
                      Row(
                        children: [
                          Icon(Icons.restaurant, color: Colors.red),
                          SizedBox(width: 8),
                          Text(
                            "Ostuni Restaurant",
                            style: TextStyle(
                                fontSize: 18.sp, fontWeight: FontWeight.bold),
                          ),
                          Spacer(),
                          Icon(Icons.star, color: Colors.orange),
                          Text("4.7 (628+)", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      /// Address with show on map

                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.grey_3.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            //Icon(Icons.location_on, color: Colors.blue),
                            Container(
                              width: 45.h, // Width of the container
                              height: 45.h, // Height of the container
                              decoration: BoxDecoration(
                                color: Colors.red, // Button color
                                borderRadius:
                                BorderRadius.circular(12), // Rounded corners
                              ),
                              child: IconButton(
                                onPressed: () {
                                  
                                },
                                icon: Icon(
                                  Icons.location_on, // Icon in the center
                                  color: Colors.white, // Icon color
                                  size: 30, // Icon size
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text:
                                      "Ostuni Restaurant, 72017 Ostuni BR, Italy",
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black,
                                ),
                                SizedBox(
                                  height: 4.h,
                                ),
                                CustomText(
                                  text: "Show on Map",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.appColors,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.red,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      
                      SizedBox(height: 16.h),

                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.grey_3.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                         //   Icon(Icons.phone, color: Colors.green),
                            Container(
                              width: 45.h, // Width of the container
                              height: 45.h, // Height of the container
                              decoration: BoxDecoration(
                                color: Colors.red, // Button color
                                borderRadius:
                                BorderRadius.circular(12), // Rounded corners
                              ),
                              child: IconButton(
                                onPressed: () {

                                },
                                icon: Icon(
                                  Icons.phone, // Icon in the center
                                  color: Colors.white, // Icon color
                                  size: 30, // Icon size
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: "+92 81291192831",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black,
                                ),
                                SizedBox(
                                  height: 4.h,
                                ),
                                CustomText(
                                  text: "Call up",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.appColors,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.red,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 12.h),

                      // Opening Hours
                      Row(
                        children: [
                          Icon(Icons.access_time, color: Colors.amber),
                          SizedBox(width: 8),
                          Text("Open Now",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Spacer(),
                          Text("9:00 AM - 23:00 PM"),
                        ],
                      ),
                      SizedBox(height: 20),

                      // About the restaurant
                      Text(
                        "About",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "You don't have to go far to find a good restaurant, we have provided all the restaurants that are near you. Now eat well, don't leave the house, you can choose your favorite food with one click. You can eat at expensive restaurants with affordable price.",
                        textAlign: TextAlign.justify,
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                      SizedBox(height: 30),

                      // Book Table Button

                    ],
                  ),

                  if(bookingController.booking_currentIndex.value==1)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        ///Restaurant Title and Rating
                        Row(
                          children: [

                            SizedBox(width: 8),
                            Text(
                              "Ostuni Restaurant",
                              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                            ),
                            Spacer(),
                            Icon(Icons.star, color: Colors.orange),
                            Text("4.7 (628+)", style: TextStyle(fontSize: 16)),
                          ],
                        ),

                        SizedBox(height: 16.h),

                        ///Grid View of Food Images and Labels
                        ListView(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          children: categories.map((category) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  category["title"],
                                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 230.h, // Adjust height as needed
                                  child: ListView.builder(
                                     //physics: NeverScrollableScrollPhysics(),

                                    scrollDirection: Axis.horizontal,
                                    itemCount: category["items"].length,
                                    itemBuilder: (context, index) {

                                      return Container(
                                        width: 180,
                                        margin: EdgeInsets.only(right: 16,top: 12),
                                        decoration: BoxDecoration(
                                          color: AppColors.neutral02,
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 4.h,
                                            ),
                                            ClipRRect(
                                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                                              child: Image.asset("${category["items"][index]["image"]}", height: 120.h, width: double.infinity, fit: BoxFit.cover),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Icon(Icons.star, color: Colors.amber, size: 16),
                                                      SizedBox(width: 4),
                                                      Text("${category["items"][index]["rating"]}", style: TextStyle(fontWeight: FontWeight.bold)),
                                                    ],
                                                  ),
                                                  SizedBox(height: 4),
                                                  Text("${category["items"][index]["name"]}", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                                  SizedBox(height: 4),
                                                  Text("\$${category["items"][index]["price"]}", style: TextStyle(fontSize: 16.sp, color: Colors.red,fontWeight:FontWeight.w600)),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(height: 20),
                              ],
                            );
                          }).toList(),
                        )
                      ],
                    ),

                  if(bookingController.booking_currentIndex.value==2)
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          CustomText(
                            text: "Ostuni Restaurant",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),

                          Row(
                            children: [

                              Icon(Icons.star,color: Colors.amber,),
                              SizedBox(
                                width: 4,
                              ),
                              CustomText(
                                text: "4.7 (628+)",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black,
                              ),
                            ],
                          )
                        ],
                      ),
                       SizedBox(
                         height: 8.h,
                       ),
                       Column(
                         children:List.generate(3, (index){

                           return _buildReviewCard();
                         }),
                       )
                     ],
                   ),

                ],
              );
            }),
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

               Get.toNamed(AppRoutes.reservationScreen);

                },
                title: "Book Table",
                fontSize: isTablet ? 16 : 14,
                fillColor: AppColors.appColors,

              ),
              SizedBox(
                height: 16.h,
              )
            ],
          ),
        ),
      );
    });
  }

  Widget _buildReviewCard() {

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 0.2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Profile image
                CustomNetworkImage(
                  imageUrl: AppConstants.profileImage,
                  height:45.h,
                  width: 45.w,
                  boxShape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 1),
                ),
                SizedBox(width: 12),
                // User's name and handle
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Samantha Payne',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '@Sam.Payne90',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Spacer(),
                // Rating
                Row(
                  children: List.generate(
                    5,
                        (index) => Icon(
                      index < 4 ? Icons.star : Icons.star_border,
                      color: Colors.yellow,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            // Verified Purchase
            Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 20,
                ),
                SizedBox(width: 4),
                Text(
                  'Verified Purchase',
                  style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 12),
            // Review text
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              child: Text(
                _isExpanded
                    ? 'Lorem ipsum dolor sit amet, consectetur adipiscing elit ut aliquam, purus sit amet luctus venenatis, lectus magna fringilla urna, porttitor rhoncus dolor purus non ipsum. Etiam vel tortor sodales, viverra nisi sit amet, malesuada arcu. Fusce ornare sit amet risus vitae mollis.'
                    : 'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ),
            SizedBox(height: 8),
            // Show more/less button
            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: Text(
                _isExpanded ? 'Show less' : 'Show more',
                style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8),
            // Date
            Text(
              '23 Nov 2021',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
