

import 'package:restaurant_booking/core/utils/app_images/app_images.dart';
import 'package:restaurant_booking/core/utils/app_strings/app_strings.dart';

class UnbordingModel {
  String image;
  String name;
  String details;

  UnbordingModel({required this.image, required this.name, required this.details});
}

List<UnbordingModel> contents = [

  UnbordingModel(
      image: AppImages.splashImage1,
      name: AppStrings.reservation,
      details: AppStrings.reservationDetails
  ),
  UnbordingModel(
      image: AppImages.splashImage2,
      name: AppStrings.order,
      details: AppStrings.reservationDetails
  ),
  UnbordingModel(
      image: AppImages.splashImage3,
      name: AppStrings.selections,
      details: AppStrings.reservationDetails
  ),
];