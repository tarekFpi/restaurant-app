
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({super.key});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {

  final List<Map<String, dynamic>> reviews = [
    {"name": "Kim Borndy", "rating": 4.5, "review": "Amazing! The room is good, better than the picture.", "avatar": "assets/images/user3.png"},
    {"name": "Mirai Kamazuki", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/images/user3.png"},
    {"name": "Izenkilen", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/images/user6.png"},
    {"name": "Rezikan Akay", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/images/user6.png"},
    {"name": "Rezingkaly", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/images/user7.png"},
    {"name": "Andizky", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/images/user7.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        appBar: CustomRoyelAppbar(titleName: "Reviews",colors: Colors.black,leftIcon: true,
          iconColors: Colors.black,),
         body: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRatingSummary(),
              SizedBox(height: 8.h),
              Text("Reviews (${reviews.length})", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Expanded(child: _buildReviewsList()),


            ],
          ),
        ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: CustomButton(
              height: 50,
              onTap: () {

                sendReview(context);
              },
              title: "Send review",
              fontSize: 14.sp,
              fillColor: AppColors.appColors,
            ),
          ),

          SizedBox(
            height: 16.h,
          )
        ],
      ),
    );
  }

  void sendReview(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (BuildContext context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height / 2.3,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Close Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Give a Review',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(Icons.clear, size: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 42),
                    Icon(Icons.star, color: Colors.amber, size: 42),
                    Icon(Icons.star, color: Colors.amber, size: 42),
                    Icon(Icons.star, color: Colors.grey, size: 42),
                    Icon(Icons.star, color: Colors.grey, size: 42),

                  ],
                ),

                const SizedBox(height: 16),
                // Review Input Field
                TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Write your review...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context); // Close the modal
                      // Add review submission logic here
                    },
                    child: const Text("Submit Review", style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  Widget _buildRatingSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("4.4", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),

        Row(
          children: [

            Expanded(
              child: Column(
                children: [
              
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(Icons.star, color: index < 4 ? Colors.amber : Colors.grey, size: 22);
                    }),
                  ),
                  SizedBox(height: 4),
                  Text("Based on 532 reviews", style: TextStyle(color: Colors.grey, fontSize: 14)),
                ],
              ),
            ),

            Expanded(
              child: Column(
                children: [
                  SizedBox(height: 10),
                  _buildRatingProgressBar(5, 0.8),
                  _buildRatingProgressBar(4, 0.6),
                  _buildRatingProgressBar(3, 0.3),
                  _buildRatingProgressBar(2, 0.2),
                  _buildRatingProgressBar(1, 0.1),
                ],
              ),
            )
          ],
        )
      ],
    );
  }

  Widget _buildRatingProgressBar(int stars, double percentage) {
    return Row(
      children: [
        Text("$stars", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        SizedBox(width: 5),
        Expanded(
          child: LinearProgressIndicator(
            value: percentage,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.appColors),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewsList() {
    return ListView.builder(
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppColors.grey_3.withOpacity(0.5),
              borderRadius: BorderRadius.circular(15),
            ),
            child: _buildReviewCard(reviews[index]));
      },
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage(review["avatar"]),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(review["name"], style: TextStyle(fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        Text(review["rating"].toString(), style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(review["review"], style: TextStyle(color: Colors.grey[700])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
