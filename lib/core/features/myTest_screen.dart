import 'package:flutter/material.dart';
import 'package:intl/intl.dart';



class ReservationPage extends StatefulWidget {
  @override
  _ReservationPageState createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = '09:40 AM';
  int _numberOfGuests = 2;

  // Function to handle date change
  void _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Function to handle time selection
  void _selectTime(String time) {
    setState(() {
      _selectedTime = time;
    });
  }

  // Function to adjust number of guests
  void _adjustGuests(int change) {
    setState(() {
      _numberOfGuests += change;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reservation Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _selectedDate = DateTime.now();
                _selectedTime = '09:40 AM';
                _numberOfGuests = 2;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Select Date Section
            Text('Select Date', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_left),
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
                    });
                  },
                ),
                Text(
                  DateFormat.yMMMM().format(_selectedDate),
                  style: TextStyle(fontSize: 16),
                ),
                IconButton(
                  icon: Icon(Icons.arrow_right),
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 8),
            GridView.builder(
              itemCount: 31,
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7, // 7 days per week
              ),
              itemBuilder: (context, index) {
                final day = index + 1;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month, day);
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: _selectedDate.day == day ? Colors.red : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$day',
                      style: TextStyle(color: _selectedDate.day == day ? Colors.white : Colors.black),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 20),

            // Select Time Section
            Text('Select Time', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => _selectTime('09:40 AM'),
                  child: Text('09:40 AM'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _selectTime('09:40 PM'),
                  child: Text('09:40 PM'),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Number of Guests Section
            Text('Number of Guests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.remove),
                  onPressed: () => _adjustGuests(-1),
                ),
                Text('$_numberOfGuests', style: TextStyle(fontSize: 18)),
                IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () => _adjustGuests(1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
