import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacypolicyScreen extends StatefulWidget {
  const PrivacypolicyScreen({super.key});

  @override
  State<PrivacypolicyScreen> createState() => _PrivacypolicyScreenState();
}

class _PrivacypolicyScreenState extends State<PrivacypolicyScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomRoyelAppbar(titleName: "Privacy Policy",colors: Colors.black,leftIcon: true,
        iconColors: Colors.black,),
       body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Privacy Section
              Column(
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
      ),

    );
  }

}
