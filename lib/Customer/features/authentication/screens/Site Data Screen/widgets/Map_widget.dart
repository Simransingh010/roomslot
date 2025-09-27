import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:latlong2/latlong.dart';

class MapWidget extends StatefulWidget {
  final String latitude;
  final String longitude;

  const MapWidget({
    Key? key,
    required this.latitude,
    required this.longitude,
  }) : super(key: key);

  @override
  _MapWidgetState createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> with TickerProviderStateMixin {
  late final MapController _mapController;
  late final LatLng _initialLatLng;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _initialLatLng = LatLng(
      double.parse(widget.latitude),
      double.parse(widget.longitude),
    );
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  void _resetMapPosition() {
    final latTween = Tween<double>(
      begin: _mapController.camera.center.latitude,
      end: _initialLatLng.latitude,
    );
    final lngTween = Tween<double>(
      begin: _mapController.camera.center.longitude,
      end: _initialLatLng.longitude,
    );
    final zoomTween = Tween<double>(
      begin: _mapController.camera.zoom,
      end: 15,
    );

    _animationController.forward(from: 0);
    _animationController.addListener(() {
      _mapController.move(
        LatLng(latTween.evaluate(_animationController),
            lngTween.evaluate(_animationController)),
        zoomTween.evaluate(_animationController),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            minZoom: 5.0,
            maxZoom: 18.0,
            initialCenter: _initialLatLng,
            initialZoom: 15,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all, // Enable all interactions
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.app',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: _initialLatLng,
                  width: 40,
                  height: 40,
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 40,
                  ),
                ),
              ],
            ),
            CircleLayer(
              circles: [
                CircleMarker(
                  point: _initialLatLng,
                  radius: 50,
                  color: Colors.blue.withOpacity(0.3),
                  borderColor: Colors.blue,
                  borderStrokeWidth: 2,
                ),
              ],
            ),
            // PolylineLayer(
            //   polylines: [
            //     Polyline(
            //       points: [latLng, LatLng(latLng.latitude + 0.1, latLng.longitude + 0.1)],
            //       strokeWidth: 4,
            //       color: Colors.red,
            //     ),
            //   ],
            // ),
          ],
        ),
        Positioned(
          top: 16,
          right: 16,
          child: Column(
            children: [
              FloatingActionButton(
                onPressed: _resetMapPosition,
                child: const Icon(Icons.my_location),
                heroTag: 'resetPosition',
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    _animationController.dispose();
    super.dispose();
  }
}
