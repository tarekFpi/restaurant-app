import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:restaurant_booking/core/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:restaurant_booking/core/utils/app_colors/app_colors.dart';

class NavigateScreen extends StatefulWidget {
  const NavigateScreen({super.key});

  @override
  State<NavigateScreen> createState() => _NavigateScreenState();
}

class _NavigateScreenState extends State<NavigateScreen> {
  GoogleMapController? _mapController;

  final LatLng _startLocation = LatLng(23.75894140290111, 90.41196249697236);
  final LatLng _endLocation = LatLng(23.762665936935676, 90.4421829267901);

  List<LatLng> polylineCoordinates = [];
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  String googleAPiKey = "AIzaSyBjXcqOT4CPR-xseDQjhJYUY0_JtlAjXRE"; // Replace with your actual API key

  @override
  void initState() {
    super.initState();
    _addMarkers();
    _getPolyline();
  }

  /// Add Start & End Markers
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

  /// Fetch and Draw Polyline
  void _getPolyline() async {
    print("🔄 Fetching route...");

    PolylinePoints polylinePoints = PolylinePoints();

    // API Request for Route
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: googleAPiKey,
      request: PolylineRequest(
        origin: PointLatLng(_startLocation.latitude, _startLocation.longitude),
        destination: PointLatLng(_endLocation.latitude, _endLocation.longitude),
        mode: TravelMode.driving,
        wayPoints: [
          PolylineWayPoint(location: "23.7601,90.4203"), // Ensure proper format
        ],
      ),
    );

    if (result.points.isEmpty) {
      print("❌ Error: No polyline points received! Check API key & internet.");
      return;
    }

    print("✅ Polyline points received: ${result.points.length}");

    polylineCoordinates.clear();
    for (PointLatLng point in result.points) {
      polylineCoordinates.add(LatLng(point.latitude, point.longitude));
    }

    setState(() {
      _polylines.clear();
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

    _adjustCamera();
  }

  /// Auto-adjust Camera to Show Route
  void _adjustCamera() {
    if (polylineCoordinates.isEmpty) return;

    LatLngBounds bounds = LatLngBounds(
      southwest: LatLng(
        polylineCoordinates.map((e) => e.latitude).reduce((a, b) => a < b ? a : b),
        polylineCoordinates.map((e) => e.longitude).reduce((a, b) => a < b ? a : b),
      ),
      northeast: LatLng(
        polylineCoordinates.map((e) => e.latitude).reduce((a, b) => a > b ? a : b),
        polylineCoordinates.map((e) => e.longitude).reduce((a, b) => a > b ? a : b),
      ),
    );

    _mapController?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(
        titleName: "Map",
        leftIcon: true,
        iconColors: Colors.black,
        colors: AppColors.appColors,
      ),
      body: Stack(
        children: [
          /// Google Map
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
        ],
      ),
    );
  }
}
