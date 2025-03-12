
import 'package:flutter/material.dart';
import 'package:restaurant_booking/core/app_routes/app_routes.dart';
import 'package:restaurant_booking/core/components/custom_button/custom_button.dart';
import 'package:restaurant_booking/core/components/custom_image/custom_image.dart';
import 'package:restaurant_booking/core/components/custom_text/custom_text.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {

  // To manage the selected payment method
  String? _selectedPaymentMethod = 'Master Card';

  bool isCreditCardSelected = true;

  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(builder: (context, constraints) {
      final isTablet = constraints.maxWidth > 600;
      return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            scrolledUnderElevation: 0,
            leading: Builder(
              builder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.black,
                      )),
                );
              },
            ),
            title: Row(
              children: [

                CustomText(
                  text: "Checkout",
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                )
              ],
            ),

          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        ///Restaurant Information
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                'assets/images/restudent.png', // Replace with your image path
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Text(
                                  'Ostuni Restaurant',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Ostuni BR, Italy',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                            Spacer(),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.orange,
                                ),
                                Text('4.7'),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // Your Booking Section
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Your Booking',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              _buildBookingRow(Icons.calendar_today, 'Dates', '12 - 14 Nov 2024'),
                              SizedBox(
                                height: 12.h,
                              ),
                              _buildBookingRow(Icons.person, 'Guest', '2 Guests'),
                              SizedBox(
                                height: 12.h,
                              ),
                              //_buildBookingRow(Icons.table_bar, 'Table type', 'Classic 2'),

                              _buildBookingRow(Icons.phone, 'Phone', '+290 0921031193'),

                              SizedBox(
                                height: 12.h,
                              ),

                           Container(
                            width: MediaQuery.sizeOf(context).width,
                              child: Text("-----------------------------------------------",style: TextStyle(color: AppColors.black_80,fontWeight: FontWeight.bold,fontSize: 14.sp),)),

                              SizedBox(
                                height: 8.h,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Price Details',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  _buildPriceDetailRow('Price', '\$139.00'),
                                  SizedBox(
                                    height: 12.h,
                                  ),
                                  _buildPriceDetailRow('Admin fee', '\$2.50'),
                                  SizedBox(
                                    height: 12.h,
                                  ),
                                  _buildPriceDetailRow('Total price', '\$141.50'),
                                ],
                              )
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 8.h,
                        ),
                        Text(
                          "If you cancel after reserving a restaurant table, the restaurant will charge a 5% cancellation fee, and if you don't show up after reserving a table, they will charge a 3% delay fee, but you can reschedule at any time.",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          maxLines: 10,
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                CustomButton(
                  height: 60.h,
                  onTap: () {
                  ///Get.toNamed(AppRoutes.reservationScreen);

                    // adding some properties
                    showModalBottomSheet(
                      context: context,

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
                          height: MediaQuery.sizeOf(context).height/3,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                            
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Title
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          
                                          const Text(
                                            'Payment Method',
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
                            
                                      // Master Card and Visa Selection
                                      _buildPaymentOption('Master Card', 'assets/images/mastercard.png', true),

                                      _buildPaymentOption('Visa', 'assets/images/visa.png', false),

                                      SizedBox(
                                        height: 8.h,
                                      ),
                                      // Add Debit Card Option


                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  title: "Select payment",
                  fontSize: isTablet ? 16 : 14,
                  fillColor: AppColors.appColors,
                ),
                SizedBox(
                  height: 16.h,
                )
              ],
            ),
          )
      );
    });
  }


  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Payment Method",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        IconButton(
          icon: Icon(Icons.close),
          onPressed: () {
            // Close modal or navigate back
          },
        ),
      ],
    );
  }

  Widget _buildCreditCardSelection() {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      tileColor: Colors.grey[100],
      leading: Checkbox(
        value: isCreditCardSelected,
        onChanged: (value) {
          setState(() {
            isCreditCardSelected = value!;
          });
        },
      ),
      title: Text(
        "Credit Card",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/visa.png', width: 30), // Replace with actual images
          SizedBox(width: 5),
          Image.asset('assets/mastercard.png', width: 30),
        ],
      ),
    );
  }

  Widget _buildPaymentDetailsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel("Card Holder Name"),
        _buildTextField("Eyasin Islam"),
        SizedBox(height: 10),
        _buildLabel("Card Number"),
        _buildTextField("1867 8362 3828 3672 3839"),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("Expire Date"),
                  _buildTextField("06/29"),
                ],
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("CVV"),
                  _buildTextField("729"),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5),
      child: Text(
        label,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[600]),
      ),
    );
  }

  Widget _buildTextField(String placeholder) {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[100],
        hintText: placeholder,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          padding: EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: () {
          // Payment confirmation logic
        },
        child: Text("Confirm", style: TextStyle(fontSize: 16, color: Colors.white)),
      ),
    );
  }

  Widget _buildBookingRow(IconData icon, String title, String value) {
    return Container(

      child: Row(
        children: [
          Icon(icon, color: Colors.black),
          SizedBox(width: 8),
          Text(
            '$title: ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
        ],
      ),
    );
  }

  Widget _buildPriceDetailRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w500)),
        Text(value,style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold),),
      ],
    );
  }

  ///Payment option row with the radio button
  Widget _buildPaymentOption(String title, String iconPath, bool isSelected) {
    return GestureDetector(
      onTap: (){
        Get.toNamed(AppRoutes.addCardScreen);
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading:Image.asset(
              iconPath,
              height: 32.h,
              width: 32.w,
            ),

            title: Text(title),
            trailing: Radio<String>(
              value: title,
              groupValue: _selectedPaymentMethod,
              onChanged: (String? value) {
                setState(() {
                  _selectedPaymentMethod = value;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
