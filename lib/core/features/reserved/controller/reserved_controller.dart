
import 'package:get/get.dart';

class ReservedController extends GetxController {


  RxInt currentIndex = 0.obs;

  RxList<String> nameList = [
    "Upcoming",
    "Past",
  ].obs;

}