import 'package:flutter/material.dart';

class Type extends StatefulWidget {
  @override
  _TypeState createState() => _TypeState();
}

class _TypeState extends State<Type> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Type"),
        SizedBox(
          height: 3,
        ),
        Row(
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: RadioListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Lighting',
                  style: TextStyle(fontSize: 12.7),
                ),
                value: 'Lighting',
                groupValue: selectedGender,
                onChanged: (value) {
                  setState(() {
                    selectedGender = value;
                  });
                },
              ),
            ),
            Flexible(
              flex: 1,
              child: RadioListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Non-Lighting', style: TextStyle(fontSize: 12.7)),
                value: 'Non-Lighting',
                groupValue: selectedGender,
                onChanged: (value) {
                  setState(() {
                    selectedGender = value;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Use MyRadioWidget like this:
