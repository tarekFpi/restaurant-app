import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_netwrok_image/custom_network_image.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/components/custom_text_field/custom_text_field.dart';
import 'package:restaurant_booking/core/components/nav_bar/nav_bar.dart';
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

class DiscoverHomeScreen extends StatefulWidget {
  const DiscoverHomeScreen({super.key});

  @override
  State<DiscoverHomeScreen> createState() => _DiscoverHomeScreenState();
}

class _DiscoverHomeScreenState extends State<DiscoverHomeScreen> {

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
                    "Agrabad 435, Chittagong",
                    style: TextStyle(
                      color: AppColors.grey_1,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Icon(Icons.location_pin, color: Colors.red, size: 18,)
                ],
              )
            ],
          ),
          actions: [

           /* Padding(
              padding: const EdgeInsets.only(right: 8),
              child: CustomNetworkImage(
                imageUrl: AppConstants.profileImage,
                height:45.h,
                width: 45.w,
                boxShape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 1),
              ),
            ),*/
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
                  height: 16.h,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                   Column(
                     mainAxisAlignment: MainAxisAlignment.start,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       CustomText(
                         text: "Today New Arivable",
                         fontSize: 16.sp,
                         fontWeight: FontWeight.w400,
                         color: AppColors.black,
                       ),

                       SizedBox(
                         height: 4.w,
                       ),
                       CustomText(
                         text: "Best of the today  food list update",
                         fontSize: 12.sp,
                         fontWeight: FontWeight.w500,
                          color: AppColors.grey_1,
                       ),
                     ],
                   ),
                    GestureDetector(
                      onTap: (){
                        Get.toNamed(AppRoutes.todayRestaurantScreen);
                      },
                      child: Row(
                        children: [
                          CustomText(
                            text: "See All",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: 4.w,
                          ),
                          Icon(Icons.arrow_forward_ios_rounded,size: 24,)
                        ],
                      ),
                    )
                  ],
                ),

                SizedBox(height: 12.h),

                _buildHorizontalList(),

                SizedBox(height: 16.h),

                // "Explore Restaurant" Section
                _buildSectionHeader(title: "Explore Restaurant", subtitle: "Check your city Near by Restaurant"),
                SizedBox(height: 16.h),

                _buildVerticalList()
              ],
            ),
          ),
        ),
        bottomNavigationBar: NavBar(currentIndex: 1),
      );
    });
  }


  ///Section Header with "See All"
  Widget _buildSectionHeader({required String title, required String subtitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
        Row(
          children: [
            CustomText(
              text: "See All",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
            SizedBox(
              width: 4.w,
            ),
            Icon(Icons.arrow_forward_ios_rounded,size: 24,)
          ],
        )
      ],
    );
  }
  // Horizontal Scrollable List for "Today New Arrivable"
  Widget _buildHorizontalList() {
    List<Map<String, String>> foodList = [
      {"image": "assets/images/recipe.png", "name": "Italian Cafe", "location": "Ambrosia Hotel & Restaurant"},
      {"image": "assets/images/recipe.png", "name": "Chinese Cafe", "location": "Handi Restaurant, Chittagong"},
      {"image": "assets/images/recipe.png", "name": "Chinese Cafe", "location": "Handi Restaurant, Chittagong"},
      {"image": "assets/images/recipe.png", "name": "Chinese Cafe", "location": "Handi Restaurant, Chittagong"},
      {"image": "assets/images/recipe.png", "name": "Chinese Cafe", "location": "Handi Restaurant, Chittagong"},
    ];

    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: foodList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: (){
              Get.toNamed(AppRoutes.bookingScreen);
            },
            child: Padding(
              padding: EdgeInsets.only(right: 10,bottom: 8),
              child: Container(
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 1)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.asset(
                        foodList[index]["image"]!,
                        height: 90,
                        width: 150,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(foodList[index]["name"]!, style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp)),
                          SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 14, color: Colors.red),
                              SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  foodList[index]["location"]!,
                                  style: TextStyle(fontSize: 12, color: Colors.grey),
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
          );
        },
      ),
    );
  }


  ///Vertical List for "Explore Restaurant"
  Widget _buildVerticalList() {
    List<Map<String, String>> restaurantList = [
      {"image": "assets/images/recipe.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
      {"image": "assets/images/recipe.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
      {"image": "assets/images/recipe.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
      {"image": "assets/images/recipe.png", "name": "Ambrosia Hotel & Restaurant", "location": "Kazi Deiry, Taiger Pass, Chittagong"},
    ];

    return Column(
      children: List.generate(restaurantList.length, (index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.horizontal(left: Radius.circular(12)),
                  child: Image.asset(
                    restaurantList[index]["image"]!,
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(restaurantList[index]["name"]!, style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(Icons.location_on, size: 14, color: Colors.red),
                            SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                restaurantList[index]["location"]!,
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {

                      Get.toNamed(AppRoutes.bookingScreen);
                    },
                    child: Text("Booking", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

}
