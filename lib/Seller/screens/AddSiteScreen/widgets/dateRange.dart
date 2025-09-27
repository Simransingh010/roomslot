import 'package:flutter/material.dart';

class DateRangeForm extends StatefulWidget {
  @override
  _DateRangeFormState createState() => _DateRangeFormState();
}

class _DateRangeFormState extends State<DateRangeForm> {
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.32,
            child: TextFormField(
              controller: _startDateController,
              decoration: InputDecoration(
                labelText: "Start Date",
                labelStyle: TextStyle(color: dark ? Colors.white : Colors.grey),
                hintText: "Enter start date",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(13)),
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2101),
                );
                if (pickedDate != null) {
                  setState(() {
                    _startDateController.text = pickedDate.toString();
                  });
                }
              },
            ),
          ),
        ),
        SizedBox(width: 8.0), // Spacing between the two text fields
        Expanded(
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.32,
            child: TextFormField(
              controller: _endDateController,
              decoration: InputDecoration(
                labelText: "End Date",
                labelStyle: TextStyle(color: dark ? Colors.white : Colors.grey),
                hintText: "Enter end date",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(13)),
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2101),
                );
                if (pickedDate != null) {
                  setState(() {
                    _endDateController.text = pickedDate.toString();
                  });
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
