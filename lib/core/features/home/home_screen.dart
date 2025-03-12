
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/components/nav_bar/nav_bar.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:restaurant_booking/core/utils/app_icons/app_icons.dart';
import 'package:restaurant_booking/core/utils/app_images/app_images.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_booking/core/utils/widgets/home_side_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context,constraints){

      final isTablet = constraints.maxWidth > 600;

      return Scaffold(
        key: _scaffoldKey,
       drawer: HomeSideDrawer(),
        appBar: AppBar(
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
          leading: Builder(
            builder: (context) {
              return Padding(
                padding: const EdgeInsets.all(6.0),
                child: GestureDetector(
                  onTap: (){
                    Scaffold.of(context).openDrawer();
                  },
                  child: CircleAvatar(
                    backgroundColor: AppColors.grey_3,
                    child: SvgPicture.asset(
                      AppIcons.menu,
                      height: isTablet ? 28.h : 16.h,
                      width: isTablet ? 28.w : 16.w,
                      color: AppColors.appColors,
                    ),
                  ),
                ),
              );
            },
          ),
          title: Column(
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Eyasin Islam",
                    style: TextStyle(
                      color: AppColors.grey_1,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            ],
          ),
          actions: [

            IconButton(
              color: Colors.red,
              onPressed: () {

                Get.toNamed(AppRoutes.notificationScreen);
              },
              icon: Icon(Icons.notification_important_outlined,color: Colors.red,),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: isTablet ? 24 : 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                CustomText(
                  text: "Hey Eyasin, Good Afternoon!",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  maxLines: 2,
                  bottom: 16.h,
                  color: AppColors.black,
                ),

                /// Search Bar
                CustomTextField(
                  hintText: AppStrings.searchEvent,
                  fillColor: AppColors.neutral02,
                  suffixIcon: Icon(Icons.search, color: AppColors.black_60),
                ),


                SizedBox(
                  height: 8.h,
                ),
                CustomText(
                  text: "Nearby",
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),

                Image.asset(AppImages.routeMap2),

               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  CustomText(
                    text: "Cuisines",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                 
                 Row(
                   children: [
                     CustomText(
                       text: "See All",
                       fontSize: 18.sp,
                       fontWeight: FontWeight.w400,
                       color: AppColors.black,
                     ),
                     SizedBox(
                       width: 4.w,
                     ),
                     Icon(Icons.arrow_forward_ios_rounded,)
                   ],
                 )
                ],
              ),

                SizedBox(
                  height: 12.h,
                ),

                SizedBox(
                  height: 60.h,
                  width: MediaQuery.sizeOf(context).width,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: (){
                          Get.toNamed(AppRoutes.restaurantsDetailsScreen);
                        },
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(24)),
                              child: Stack(
                                children: [
                                  Image.asset(
                                    AppImages.recipe,
                                    width: 120,
                                    height: 60,
                                    fit: BoxFit.fill,
                                  ),
                                  Container(
                                    width: 120,
                                    height: 60,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.4),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text(
                                      "Italian",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(
                  height: 16.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    CustomText(
                      text: "Discover Restaurants",
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),

                    Row(
                      children: [
                        CustomText(
                          text: "See All",
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black,
                        ),
                        SizedBox(
                          width: 4.w,
                        ),
                        Icon(Icons.arrow_forward_ios_rounded,)
                      ],
                    )
                  ],
                ),

                SizedBox(
                  height: 12.h,
                ),
                
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(4, (index){

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Container(
                          width: 100.w,
                          height: 30.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text("Cuisines", style: TextStyle(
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
                  height: 16.h,
                ),

                Column(
                children: List.generate(3, (index){

                return GestureDetector(
                  onTap: (){
                    Get.toNamed(AppRoutes.bookingScreen);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color:Colors.white60.withOpacity(0.8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey,
                              offset: Offset(0.0, 1.0), //(x,y)
                              blurRadius: 6.0,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                // Restaurant Image
                                Image.asset(
                                  "assets/images/restudent.png", // Replace with actual image asset
                                  height: 180,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),

                                // Discount Badge
                                Positioned(
                                  top: 10,
                                  left: 10,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.red.withOpacity(0.9),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      "🔥 Up to 10%",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                                // Favorite Icon
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 18,
                                    child: Icon(
                                      Icons.favorite_border,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Restaurant Details
                            Padding(
                              padding: EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Restaurant Name & Rating
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Ostuni Restaurant",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.star, color: Colors.amber, size: 18),
                                          SizedBox(width: 4),
                                          Text(
                                            "4.7 (628 Reviews)",
                                            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 6),

                                  // Restaurant Info (Time, Cuisine, Price)
                                  Row(
                                    children: [
                                      Icon(Icons.access_time, size: 16, color: Colors.redAccent),
                                      SizedBox(width: 4),
                                      Text("25 min", style: TextStyle(color: Colors.grey[600])),

                                      SizedBox(width: 10),

                                      Icon(FontAwesomeIcons.dotCircle, size: 8, color: Colors.redAccent),
                                      SizedBox(width: 4),
                                      Text("\$", style: TextStyle(color: Colors.grey[600])),

                                      SizedBox(width: 10),

                                      Icon(FontAwesomeIcons.utensils, size: 14, color: Colors.redAccent),
                                      SizedBox(width: 4),
                                      Text("Italian", style: TextStyle(color: Colors.grey[600])),
                                    ],
                                  ),

                                  SizedBox(height: 8),

                                  ///Location
                                  Row(
                                    children: [
                                      Icon(Icons.location_on, size: 16, color: Colors.redAccent),
                                      SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          "Via Cesare Braico, 37, 72017 Ostuni BR, Italy",
                                          style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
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
                  ),
                );
              }),
            ),

            ],
            ),
          ),
        ),
        bottomNavigationBar: NavBar(currentIndex: 0),
      );
    });
  }
}
