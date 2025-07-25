import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart';

class NearbyHospitalsScreen extends StatefulWidget {
  const NearbyHospitalsScreen({super.key});

  @override
  _NearbyHospitalsScreenState createState() => _NearbyHospitalsScreenState();
}

class _NearbyHospitalsScreenState extends State<NearbyHospitalsScreen> {
  bool _loading = false;
  Position? _currentPosition;
  String _cityName = "Unknown";

  Future<void> _openNearbyHospitals() async {
    setState(() => _loading = true);

    try {
      // Request location permission
      var status = await Permission.location.request();
      if (!status.isGranted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Location permission denied')),
        );
        return;
      }

      // Get current location
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _currentPosition = position;
      });

      // Reverse geocode to get city name
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (placemarks.isNotEmpty && placemarks.first.locality != null) {
          setState(() {
            _cityName = placemarks.first.locality!;
          });
        }
      } catch (e) {
        print("Geocoding failed: $e");
        setState(() {
          _cityName = "Unavailable";
        });
      }

      // Open Google Maps with nearby hospitals
      final url =
          'https://www.google.com/maps/search/hospitals/@${position.latitude},${position.longitude},15z';

      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url),
            mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch Google Maps')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nearby Hospitals'),
      ),
      body: Center(
        child: _loading
            ? CircularProgressIndicator()
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: Icon(Icons.local_hospital),
              label: Text("Find Nearby Hospitals"),
              onPressed: _openNearbyHospitals,
            ),
            SizedBox(height: 20),
            if (_currentPosition != null) ...[
              Text(
                'Latitude: ${_currentPosition!.latitude.toStringAsFixed(4)}',
                style: TextStyle(fontSize: 16),
              ),
              Text(
                'Longitude: ${_currentPosition!.longitude.toStringAsFixed(4)}',
                style: TextStyle(fontSize: 16),
              ),
            ] else
              Text('Location not fetched yet'),
            SizedBox(height: 10),
            Text(
              'City: $_cityName',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}