
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';



class BookingController extends GetxController {


  RxInt booking_currentIndex = 0.obs;

  RxList<String> nameList = [
    "Details",
    "Menu",
    "Reviews",
  ].obs;

}