import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'attend_date_select.dart';
import 'complete_date_select.dart';

class EntryPage extends StatefulWidget {
  const EntryPage({super.key});

  @override
  State<EntryPage> createState() => _EntryPageState();
}

class _EntryPageState extends State<EntryPage> {
  String roadValue = 'Sathy';
  List<String> roadValues = [
    'Sathy',
    'Avinashi',
    'Trichy',
    'Pollachi',
    'Palakkad',
    'Mettupalayam',
    'Thadagam',
  ];
  String attendServiceEngineer = 'Sundarraj';
  List<String> attendServiceEngineers = [
    'Sundarraj',
    'Venkatesh',
    'Antony Selvam',
    'Sasikumar',
  ];
  String completeServiceEngineer = 'Sundarraj';
  List<String> completedServiceEngineers = [
    'Sundarraj',
    'Venkatesh',
    'Antony Selvam',
    'Sasikumar',
  ];
  String statusvalue = 'Pending';
  List<String> statusValues = ['Pending', 'Payment', 'Cancelled', 'Completed'];
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    //double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text('Register', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 10),
            DateBoxPage(),
            SizedBox(height: 10),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'ID',
                  hintText: 'Enter ID Number',
                  prefixIcon: Icon(Icons.numbers),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Company Name',
                  hintText: 'Enter Company Name',
                  prefixIcon: Icon(Icons.apartment),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Phone No',
                  hintText: 'Enter Phone Number',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Contact Person',
                  hintText: 'Enter Contact Person Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Area',
                  hintText: 'Enter Area',
                  prefixIcon: Icon(Icons.add_location),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            Container(
              width: screenWidth - 10,
              height: 76,

              padding: EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 2),
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey[200],
              ),

              // rounded corners
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 5),
                      Icon(Icons.add_road),
                      SizedBox(width: 7),
                      Text(' Road'),
                    ],
                  ),

                  Row(
                    children: [
                      SizedBox(width: 25),
                      DropdownButton<String>(
                        dropdownColor: Colors.grey[200],
                        focusColor: Colors.grey[200],
                        underline: SizedBox(),

                        value: roadValue,

                        onChanged: (String? newValue) {
                          setState(() {
                            roadValue = newValue!;
                          });
                        },
                        items: roadValues.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: TextStyle(
                                color: Colors.black,
                                backgroundColor: Colors.grey[200],
                                fontSize: 20,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Machine',
                  hintText: 'Enter Machine Details',
                  prefixIcon: Icon(Icons.scale_rounded),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Complaint',
                  hintText: 'Enter Machine Complaint',
                  prefixIcon: Icon(Icons.error),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Solution',
                  hintText: 'Enter Solution',
                  prefixIcon: Icon(Icons.local_hospital),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: screenWidth - 10,
              height: 70,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Charges',
                  hintText: 'Enter Bill Amount',
                  prefixIcon: Icon(Icons.currency_rupee),
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey[200],
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
            AttendDateSelector(),
            SizedBox(height: 10),
            Container(
              width: screenWidth - 10,
              height: 76,

              padding: EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 2),
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey[200],
              ),

              // rounded corners
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 5),
                      Icon(Icons.engineering),
                      SizedBox(width: 7),
                      Text('Attended By'),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 25),
                      DropdownButton<String>(
                        dropdownColor: Colors.grey[200],
                        focusColor: Colors.grey[200],
                        underline: SizedBox(),

                        value: completeServiceEngineer,
                        onChanged: (String? newValue) {
                          setState(() {
                            completeServiceEngineer = newValue!;
                          });
                        },
                        items: completedServiceEngineers.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: TextStyle(
                                color: Colors.black,
                                backgroundColor: Colors.grey[200],
                                fontSize: 20,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            CompleteDateSelector(),
            SizedBox(height: 10),
            Container(
              width: screenWidth - 10,
              height: 76,

              padding: EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 2),
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey[200],
              ),
              // rounded corners
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 5),
                      Icon(Icons.engineering),
                      SizedBox(width: 7),
                      Text('Completed By'),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 25),
                      DropdownButton<String>(
                        dropdownColor: Colors.grey,
                        focusColor: Colors.grey,
                        underline: SizedBox(),

                        value: attendServiceEngineer,
                        onChanged: (String? newValue) {
                          setState(() {
                            attendServiceEngineer = newValue!;
                          });
                        },
                        items: attendServiceEngineers.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: TextStyle(
                                color: Colors.black,
                                backgroundColor: Colors.grey[200],
                                fontSize: 20,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: screenWidth - 10,
              height: 76,

              padding: EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 2),
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey[200],
              ),

              // rounded corners
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 5),
                      Icon(Icons.work),
                      SizedBox(width: 7),
                      Text('Status'),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 25),
                      DropdownButton<String>(
                        dropdownColor: Colors.grey[200],
                        focusColor: Colors.grey[200],
                        underline: SizedBox(),

                        value: statusvalue,
                        onChanged: (String? newValue) {
                          setState(() {
                            statusvalue = newValue!;
                          });
                        },
                        items: statusValues.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: TextStyle(
                                color: Colors.black,
                                backgroundColor: Colors.grey[200],
                                fontSize: 20,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    fixedSize: Size(140, 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(5),
                    ),
                  ),

                  child: Text(
                    'Save',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    fixedSize: Size(140, 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(5),
                    ),
                  ),

                  child: Text(
                    'View',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DateBoxPage extends StatelessWidget {
  const DateBoxPage({super.key});

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

    return Center(
      child: Column(
        children: [
          Container(
            width: 120,
            height: 55,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              //color: Colors.blue[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            child: Text(
              formattedDate,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
