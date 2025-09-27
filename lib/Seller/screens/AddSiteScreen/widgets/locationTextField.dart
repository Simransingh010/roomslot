import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationForm extends StatefulWidget {
  @override
  _LocationFormState createState() => _LocationFormState();
}

class _LocationFormState extends State<LocationForm> {
  final TextEditingController _locationController = TextEditingController();
  final bool dark = false;
  Position? _currentPosition;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _locationController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "Location",
                      labelStyle:
                          TextStyle(color: dark ? Colors.white : Colors.grey),
                      hintText: "Select or enter location",
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(13)),
                        borderSide: BorderSide(color: Colors.blue),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.arrow_drop_down),
                  onPressed: () async {
                    await _getCurrentLocation();
                    await _showLocationDropdown(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    _currentPosition = await Geolocator.getCurrentPosition();
  }

  Future<void> _showLocationDropdown(BuildContext context) async {
    final result = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Select Location"),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop("Current Location");
                },
                child: Text("Current Location"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop("Other Location");
                },
                child: Text("Other Location"),
              ),
            ],
          ),
        ),
      ),
    );

    if (result != null) {
      if (result == "Current Location") {
        _locationController.text =
            "Current Location: (${_currentPosition?.latitude}, ${_currentPosition?.longitude})";
      } else {
        // Handle other location selection
      }
    }
  }
}
