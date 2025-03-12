
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AdminController extends GetxController {

  RxInt currentIndex = 0.obs;

  RxList<String> adminstratiorNameList = [
    "Current Reservation",
    "  Recent Cancellations",
    "Recent Cancellations",
  ].obs;

}