import 'package:geolocator/geolocator.dart';

class LocationService {
  // Lokasi kantor/sekolah
  static const double targetLatitude = -6.200000;
  static const double targetLongitude = 106.816666;
  static const double maxDistanceInMeters = 100; // 100 meter

  static Future<bool> isWithinTargetLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Cek apakah service aktif
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    // Cek permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    // Ambil lokasi sekarang
    final position = await Geolocator.getCurrentPosition();

    final distance = Geolocator.distanceBetween(
      position.latitude,
      position.longitude,
      targetLatitude,
      targetLongitude,
    );

    return distance <= maxDistanceInMeters;
  }
}
