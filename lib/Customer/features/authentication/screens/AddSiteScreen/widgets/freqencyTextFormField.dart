import 'package:flutter/material.dart';

class TimesPerHourForm extends StatefulWidget {
  @override
  _TimesPerHourFormState createState() => _TimesPerHourFormState();
}

class _TimesPerHourFormState extends State<TimesPerHourForm> {
  final TextEditingController _timesPerHourController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Times per Hour",
              style: TextStyle(color: dark ? Colors.white : Colors.black)),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.32,
            child: TextFormField(
              controller: _timesPerHourController,
              decoration: InputDecoration(
                labelText: "Times/Hour",
                labelStyle: TextStyle(color: dark ? Colors.grey : Colors.grey),
                hintText: "Enter number of times",
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(13)),
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
          ),
        ],
      ),
    );
  }
}
