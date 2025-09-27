import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:latlong2/latlong.dart';
import 'package:geocoding/geocoding.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MapScreen extends StatefulWidget {
  final String initialAddress;

  MapScreen({required this.initialAddress});

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  LatLng _selectedLocation = LatLng(0, 0);
  MapController _mapController = MapController();
  TextEditingController _searchController = TextEditingController();
  List<LatLng> _routePoints = [];
  bool _drawMode = false;
  List<String> _citySuggestions = [];
  String _selectedAddress = '';

  @override
  void initState() {
    super.initState();
    _getInitialLocation();
  }

  void _getInitialLocation() async {
    try {
      List<Location> locations =
          await locationFromAddress(widget.initialAddress);
      if (locations.isNotEmpty) {
        setState(() {
          _selectedLocation =
              LatLng(locations.first.latitude, locations.first.longitude);
        });
        _mapController.move(_selectedLocation, 15);
      }
    } catch (e) {
      print("Error getting initial location: $e");
    }
  }

  void _searchLocation() async {
    String searchQuery = _searchController.text;
    try {
      List<Location> locations = await locationFromAddress(searchQuery);
      if (locations.isNotEmpty) {
        setState(() {
          _selectedLocation =
              LatLng(locations.first.latitude, locations.first.longitude);
        });
        _mapController.move(_selectedLocation, 15);
      }
    } catch (e) {
      print("Error searching location: $e");
    }
  }

  void _getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );
      setState(() {
        _selectedLocation = LatLng(position.latitude, position.longitude);
      });
      _mapController.move(_selectedLocation, 15);
    } catch (e) {
      print("Error getting current location: $e");
    }
  }

  Future<void> _getCitySuggestions(String input) async {
    if (input.length < 3) {
      setState(() => _citySuggestions = []);
      return;
    }

    final response = await http.get(Uri.parse(
        'https://api.teleport.org/api/cities/?search=$input&limit=5'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final suggestions = data['_embedded']['city:search-results']
          .map<String>((city) => city['matching_full_name'] as String)
          .toList();
      setState(() => _citySuggestions = suggestions);
    } else {
      print('Failed to fetch city suggestions');
    }
  }

  void _onCitySelected(String city) {
    _searchController.text = city;
    _searchLocation();
  }

  void _updateSelectedAddress() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        _selectedLocation.latitude,
        _selectedLocation.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        setState(() {
          _selectedAddress =
              "${place.name}, ${place.locality}, ${place.administrativeArea}";
        });
      }
    } catch (e) {
      print("Error getting address: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Select Location',
          style: TextStyle(color: Colors.black, fontSize: RSizes.md),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, _selectedAddress);
            },
            child: Text(
              'Confirm',
              style: TextStyle(color: Colors.blue, fontSize: RSizes.md),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search location',
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: _searchLocation,
                ),
              ),
              onChanged: (value) {
                _getCitySuggestions(value);
              },
              onSubmitted: (value) {
                _searchLocation();
              },
            ),
          ),
          if (_citySuggestions.isNotEmpty)
            Container(
              height: 200,
              child: ListView.builder(
                itemCount: _citySuggestions.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_citySuggestions[index]),
                    onTap: () => _onCitySelected(_citySuggestions[index]),
                  );
                },
              ),
            ),
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: _selectedLocation,
                    initialZoom: 15,
                    onTap: (tapPosition, point) {
                      setState(() {
                        _selectedLocation = point;
                      });
                      _updateSelectedAddress();
                    },
                    interactionOptions: InteractionOptions(
                      flags: InteractiveFlag.all,
                      enableMultiFingerGestureRace: true,
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.app',
                      maxZoom: 19,
                      maxNativeZoom: 19,
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          width: 80.0,
                          height: 80.0,
                          point: _selectedLocation,
                          child: Column(
                            children: [
                              Icon(Icons.location_pin,
                                  color: Colors.red, size: 40),
                              Container(
                                color: Colors.white,
                                padding: EdgeInsets.all(4),
                                child: Text('Selected',
                                    style: TextStyle(fontSize: 12)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: _routePoints,
                          strokeWidth: 4.0,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                    RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution(
                          'OpenStreetMap contributors',
                          onTap: () => launchUrl(
                              Uri.parse('https://openstreetmap.org/copyright')),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                  right: 16,
                  bottom: 16,
                  child: Column(
                    children: [
                      FloatingActionButton(
                        heroTag: "zoomIn",
                        child: Icon(Icons.add),
                        onPressed: () {
                          final currentZoom = _mapController.camera.zoom;
                          _mapController.move(
                              _mapController.camera.center, currentZoom + 1);
                        },
                      ),
                      SizedBox(height: 8),
                      FloatingActionButton(
                        heroTag: "zoomOut",
                        child: Icon(Icons.remove),
                        onPressed: () {
                          final currentZoom = _mapController.camera.zoom;
                          _mapController.move(
                              _mapController.camera.center, currentZoom - 1);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
