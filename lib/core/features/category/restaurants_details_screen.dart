
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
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
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class RestaurantsDetailsScreen extends StatefulWidget {
  const RestaurantsDetailsScreen({super.key});

  @override
  State<RestaurantsDetailsScreen> createState() => _RestaurantsDetailsScreenState();
}

class _RestaurantsDetailsScreenState extends State<RestaurantsDetailsScreen> {

  late GoogleMapController mapController;

  static const CameraPosition _initialPosition =
  CameraPosition(target: LatLng(37.7749, -122.4194), zoom: 14.0);

  final Set<Marker> _markers = {
    Marker(
      markerId: MarkerId('1'),
      position: LatLng(37.7749, -122.4194), // Example coordinates for marker 1
      infoWindow: InfoWindow(title: 'Restaurant 1'),
      onTap: () {

        // adding some properties
        showModalBottomSheet(
          context: Get.context!,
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
      }
    ),
    Marker(
      markerId: MarkerId('2'),
      position: LatLng(37.7849, -122.4294), // Example coordinates for marker 2
      infoWindow: InfoWindow(title: 'Restaurant 2'),
      onTap: (){
        // adding some properties
        showModalBottomSheet(
          context: Get.context!,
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
      }
    ),
    Marker(
      markerId: MarkerId('3'),
      position: LatLng(37.7949, -122.4394), // Example coordinates for marker 3
      infoWindow: InfoWindow(title: 'Restaurant 3'),
      onTap: (){

        // adding some properties
        showModalBottomSheet(
          context: Get.context!,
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
      }
    ),
    // Add more markers here
  };

  // To ensure all markers are visible, calculate the bounds and adjust the camera
  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    _updateCameraPosition();
  }

  void _updateCameraPosition() {
    // Adjust the camera to fit all markers
    LatLngBounds bounds = _calculateBounds();
    mapController.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 50), // 50 is padding
    );
  }

  LatLngBounds _calculateBounds() {
    double? minLat, minLng, maxLat, maxLng;
    for (var marker in _markers) {
      if (minLat == null || marker.position.latitude < minLat) minLat = marker.position.latitude;
      if (minLng == null || marker.position.longitude < minLng) minLng = marker.position.longitude;
      if (maxLat == null || marker.position.latitude > maxLat) maxLat = marker.position.latitude;
      if (maxLng == null || marker.position.longitude > maxLng) maxLng = marker.position.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(minLat!, minLng!),
      northeast: LatLng(maxLat!, maxLng!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(titleName: 'Find Nearby Restaurants',
        leftIcon: true,iconColors: Colors.black,colors: Colors.black,fontSize: 20.sp,),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search restaurants',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [

                GoogleMap(
                  onMapCreated: _onMapCreated,
                  initialCameraPosition: _initialPosition,
                  markers: _markers,
                ),
                Positioned(
                  bottom: 4,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 320.h,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(6, (index){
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
                                                Text(
                                                  "Via Cesare Braico, 37, 72017 Ostuni BR, Italy",
                                                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                                                  maxLines: 3,
                                                  overflow: TextOverflow.ellipsis,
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
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


}
