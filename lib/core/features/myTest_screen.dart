import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: PrivacyPolicyScreen(),
  ));
}

class PrivacyPolicyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Privacy Policy"),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Privacy Section
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Privacy",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                        "Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. "
                        "Sapien, consequat ultrices morbi orci semper sit nulla. "
                        "Leo auctor ut etiam est, amet aliquet ut vivamus. "
                        "Odio vulputate est id tincidunt fames.",
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                        "Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. "
                        "Sapien, consequat ultrices morbi orci semper sit nulla. "
                        "Leo auctor ut etiam est, amet aliquet ut vivamus. "
                        "Odio vulputate est id tincidunt fames.",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Changes to the Service and/or Policy Section
            Text(
              "Changes to the Service and/or Policy:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                  "Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. "
                  "Sapien, consequat ultrices morbi orci semper sit nulla. "
                  "Leo auctor ut etiam est, amet aliquet ut vivamus. "
                  "Odio vulputate est id tincidunt fames.",
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 8),
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                  "Eget ornare quam vel facilisis feugiat amet sagittis arcu, tortor. "
                  "Sapien, consequat ultrices morbi orci semper sit nulla. "
                  "Leo auctor ut etiam est, amet aliquet ut vivamus. "
                  "Odio vulputate est id tincidunt fames.",
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
