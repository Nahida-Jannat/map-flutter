import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Free Map App',
      theme: ThemeData(primarySwatch: Colors.green),
      debugShowCheckedModeBanner: false, // THIS REMOVES THE DEBUG BANNER
      home: const OSMMapScreen(),
    );
  }
}

class OSMMapScreen extends StatefulWidget {
  const OSMMapScreen({super.key});

  @override
  State<OSMMapScreen> createState() => _OSMMapScreenState();
}

class _OSMMapScreenState extends State<OSMMapScreen> {
  final MapController _mapController = MapController();

  // Sample markers for Bangladesh
  final List<Marker> _markers = [
    Marker(
      point: const LatLng(23.8103, 90.4125), // Dhaka
      width: 40,
      height: 40,
      child: const Icon(
        Icons.location_pin,
        color: Colors.red,
        size: 35,
      ),
    ),
    Marker(
      point: const LatLng(22.3569, 91.7832), // Chittagong
      width: 40,
      height: 40,
      child: const Icon(
        Icons.location_on,
        color: Colors.blue,
        size: 35,
      ),
    ),
    Marker(
      point: const LatLng(24.3745, 88.6042), // Rajshahi
      width: 40,
      height: 40,
      child: const Icon(
        Icons.location_on,
        color: Colors.green,
        size: 35,
      ),
    ),
    Marker(
      point: const LatLng(22.8456, 89.5403), // Khulna
      width: 40,
      height: 40,
      child: const Icon(
        Icons.location_on,
        color: Colors.orange,
        size: 35,
      ),
    ),
    Marker(
      point: const LatLng(24.8949, 91.8687), // Sylhet
      width: 40,
      height: 40,
      child: const Icon(
        Icons.location_on,
        color: Colors.purple,
        size: 35,
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bangladesh Map - OpenStreetMap'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          center: const LatLng(23.8103, 90.4125),
          zoom: 7.0,
          maxZoom: 18.0,
          minZoom: 6.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.freemapapp',
            maxNativeZoom: 18,
            maxZoom: 18,
          ),
          MarkerLayer(markers: _markers),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _centerToDhaka,
        backgroundColor: Colors.green,
        child: const Icon(Icons.center_focus_strong),
        tooltip: 'Center to Dhaka',
      ),
    );
  }

  void _centerToDhaka() {
    _mapController.move(
      const LatLng(23.8103, 90.4125),
      8.0,
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }
}