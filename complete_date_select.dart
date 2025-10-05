import 'package:flutter/material.dart';

class CompleteDateSelector extends StatefulWidget {
  const CompleteDateSelector({super.key});

  @override
  State<CompleteDateSelector> createState() => _CompleteDateSelectorState();
}

class _CompleteDateSelectorState extends State<CompleteDateSelector> {
  DateTime? selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    //double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth - 10,
      height: 76,

      padding: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue, width: 2),
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey[200],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(width: 5),
              Icon(Icons.calendar_month),
              SizedBox(width: 7),
              Text('Completed Date'),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(width: 5),
              Text(
                selectedDate != null
                    ? '${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}'
                    : 'No date selected',
                style: const TextStyle(fontSize: 18),
              ),
              SizedBox(width: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(140, 20),
                  shape: RoundedRectangleBorder(),
                ),

                onPressed: () => _selectDate(context),
                child: const Text(
                  'Select Date',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
