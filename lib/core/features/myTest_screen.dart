import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  GoogleMapController? _mapController;

  final LatLng _startLocation = LatLng(37.7749, -122.4194); // Example Start Location (San Francisco)
  final LatLng _endLocation = LatLng(37.7849, -122.4094); // Example End Location (Destination)

  List<LatLng> polylineCoordinates = [];
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  String googleAPiKey = "AIzaSyDmf-zlsUHhh_9kgfAfXfsUdGqWmiiYSQU";

  @override
  void initState() {
    super.initState();
    _addMarkers();
    _getPolyline(); // Fetches route
  }

  void _addMarkers() {
    setState(() {
      _markers.add(
        Marker(
          markerId: MarkerId("start"),
          position: _startLocation,
          infoWindow: InfoWindow(title: "Sector 22"),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );

      _markers.add(
        Marker(
          markerId: MarkerId("end"),
          position: _endLocation,
          infoWindow: InfoWindow(title: "Kansas"),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    });
  }

  void _getPolyline() async {

    PolylinePoints polylinePoints = PolylinePoints();


    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: googleAPiKey,
      request: PolylineRequest(
        origin: PointLatLng(_startLocation.latitude, _startLocation.longitude),
        destination:PointLatLng(_endLocation.latitude, _endLocation.longitude),
        mode: TravelMode.driving,
        wayPoints: [PolylineWayPoint(location: "Sabo, Yaba Lagos Nigeria")],
      ),
    );

    if (result.points.isNotEmpty) {

      result.points.forEach((PointLatLng point) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      });

      setState(() {
        _polylines.add(
          Polyline(
            polylineId: PolylineId("route"),
            points: polylineCoordinates,
            color: Colors.red,
            width: 4,
            patterns: [PatternItem.dash(20), PatternItem.gap(10)], // Dotted Route
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          ///Google Map
          GoogleMap(
            initialCameraPosition: CameraPosition(target: _startLocation, zoom: 14),
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
            },
            markers: _markers,
            polylines: _polylines,
            mapType: MapType.normal,
            myLocationButtonEnabled: false,
          ),

          // Floating Navigate Button
          Positioned(
            bottom: 30,
            left: 16,
            right: 16,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                // Navigate action
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.navigation, color: Colors.white),
                  SizedBox(width: 8),
                  Text("Navigate", style: TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
