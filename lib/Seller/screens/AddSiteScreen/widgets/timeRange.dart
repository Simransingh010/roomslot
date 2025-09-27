import 'package:flutter/material.dart';

class TimeRangeForm extends StatefulWidget {
  @override
  _TimeRangeFormState createState() => _TimeRangeFormState();
}

class _TimeRangeFormState extends State<TimeRangeForm> {
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _endTimeController = TextEditingController();

  Future<void> _selectTime(
      BuildContext context, TextEditingController controller) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        controller.text = picked.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Display Time",
              style: TextStyle(color: dark ? Colors.white : Colors.black)),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.32,
                child: TextFormField(
                  controller: _startTimeController,
                  decoration: InputDecoration(
                    labelText: "Start Time",
                    labelStyle:
                        TextStyle(color: dark ? Colors.grey : Colors.grey),
                    hintText: "Select start time",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(13)),
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                  ),
                  readOnly: true,
                  onTap: () => _selectTime(context, _startTimeController),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.32,
                child: TextFormField(
                  controller: _endTimeController,
                  decoration: InputDecoration(
                    labelText: "End Time",
                    labelStyle:
                        TextStyle(color: dark ? Colors.grey : Colors.grey),
                    hintText: "Select end time",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(13)),
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                  ),
                  readOnly: true,
                  onTap: () => _selectTime(context, _endTimeController),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
