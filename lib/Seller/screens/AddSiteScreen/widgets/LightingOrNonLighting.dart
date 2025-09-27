import 'package:flutter/material.dart';

class LightingOrNonLighting extends StatefulWidget {
  const LightingOrNonLighting({Key? key}) : super(key: key);

  @override
  _LightingOrNonLightingState createState() => _LightingOrNonLightingState();
}

class _LightingOrNonLightingState extends State<LightingOrNonLighting> {
  String? _selectedOption;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select one of the following:',
          // style: Theme.of(context).textTheme.headline6,
        ),
        RadioListTile<String>(
          title: const Text('Option 1'),
          value: 'Option 1',
          groupValue: _selectedOption,
          onChanged: (String? value) {
            setState(() {
              _selectedOption = value;
            });
          },
        ),
        RadioListTile<String>(
          title: const Text('Option 2'),
          value: 'Option 2',
          groupValue: _selectedOption,
          onChanged: (String? value) {
            setState(() {
              _selectedOption = value;
            });
          },
        ),
      ],
    );
  }
}
