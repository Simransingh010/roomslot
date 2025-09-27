import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geocoding/geocoding.dart';

class MapSelector extends StatefulWidget {
  final Function(LatLng, String) onPositionSelected;

  const MapSelector({
    Key? key,
    required this.onPositionSelected,
  }) : super(key: key);

  @override
  _MapSelectorState createState() => _MapSelectorState();
}

class _MapSelectorState extends State<MapSelector> {
  late final MapController _mapController;
  LatLng? _selectedPosition;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  Future<void> _getAddressFromLatLng(LatLng position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        String address =
            '${placemark.subLocality} ${placemark.locality} ${placemark.administrativeArea} ${placemark.country}';
        widget.onPositionSelected(position, address);
      }
    } catch (e) {
      print('Error getting address: $e');
    }
  }

  Future<void> _searchLocation() async {
    try {
      List<Location> locations =
          await locationFromAddress(_searchController.text);
      if (locations.isNotEmpty) {
        LatLng newPosition =
            LatLng(locations.first.latitude, locations.first.longitude);
        _mapController.move(newPosition, 15);
        // Remove the following lines:
        // setState(() {
        //   _selectedPosition = newPosition;
        // });
        // _getAddressFromLatLng(newPosition);
      }
    } catch (e) {
      print('Error searching location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter:
                LatLng(31.1048, 77.1734), // Centered on Himachal Pradesh
            initialZoom: 8,
            onTap: (tapPosition, point) {
              setState(() {
                _selectedPosition = point;
              });
              _getAddressFromLatLng(point);
            },
            interactionOptions: InteractionOptions(
              flags: InteractiveFlag.all,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.app',
            ),
            if (_selectedPosition != null)
              MarkerLayer(
                markers: [
                  Marker(
                    point: _selectedPosition!,
                    width: 40,
                    height: 40,
                    child: Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 40,
                    ),
                  ),
                ],
              ),
          ],
        ),
        Positioned(
          top: 16,
          left: 16,
          right: 16,
          child: Container(
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search location',
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                    onSubmitted: (_) => _searchLocation(),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.search),
                  onPressed: _searchLocation,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          right: 16,
          child: Column(
            children: [
              FloatingActionButton(
                onPressed: () {
                  _mapController.move(_mapController.camera.center,
                      _mapController.camera.zoom + 1);
                },
                child: Icon(Icons.add),
                heroTag: 'zoom_in',
              ),
              SizedBox(height: 8),
              FloatingActionButton(
                onPressed: () {
                  _mapController.move(_mapController.camera.center,
                      _mapController.camera.zoom - 1);
                },
                child: Icon(Icons.remove),
                heroTag: 'zoom_out',
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: FloatingActionButton(
            onPressed: () {
              if (_selectedPosition != null) {
                _getAddressFromLatLng(_selectedPosition!);
              }
            },
            child: Icon(Icons.check),
            heroTag: 'confirm',
          ),
        ),
      ],
    );
  }
}
