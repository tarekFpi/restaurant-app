import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ReviewsScreen(),
    );
  }
}

class ReviewsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> reviews = [
    {"name": "Kim Borndy", "rating": 4.5, "review": "Amazing! The room is good, better than the picture.", "avatar": "assets/user1.png"},
    {"name": "Mirai Kamazuki", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/user2.png"},
    {"name": "Izenkilen", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/user3.png"},
    {"name": "Rezikan Akay", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/user4.png"},
    {"name": "Rezingkaly", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/user5.png"},
    {"name": "Andizky", "rating": 5.0, "review": "The service is on point, and I really like the facilities. Good job!", "avatar": "assets/user6.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: Text("Reviews", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRatingSummary(),
            SizedBox(height: 20),
            Text("Reviews (${reviews.length})", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Expanded(child: _buildReviewsList()),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("4.4", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
        Row(
          children: List.generate(5, (index) {
            return Icon(Icons.star, color: index < 4 ? Colors.amber : Colors.grey, size: 22);
          }),
        ),
        SizedBox(height: 4),
        Text("Based on 532 reviews", style: TextStyle(color: Colors.grey, fontSize: 14)),
        SizedBox(height: 10),
        _buildRatingProgressBar(5, 0.8),
        _buildRatingProgressBar(4, 0.6),
        _buildRatingProgressBar(3, 0.3),
        _buildRatingProgressBar(2, 0.2),
        _buildRatingProgressBar(1, 0.1),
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
            valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewsList() {
    return ListView.builder(
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        return _buildReviewCard(reviews[index]);
      },
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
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
