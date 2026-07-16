import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class GeoService {
  final Geocoding _geocoding = Geocoding();

  Future<bool> ensureLocationPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception(
        'Layanan lokasi belum aktif. Silakan nyalakan GPS terlebih dahulu.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception(
          'Izin lokasi ditolak. Aktifkan izin lokasi agar bisa absen.',
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Izin lokasi diblokir. Buka pengaturan aplikasi untuk mengaktifkannya.',
      );
    }

    return true;
  }

  Future<Position> getCurrentPosition() async {
    await ensureLocationPermission();
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  Future<String> getAddressFromCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    final placemarks = await _geocoding.placemarkFromCoordinates(
      latitude,
      longitude,
    );
    if (placemarks.isEmpty) {
      return '$latitude, $longitude';
    }

    final place = placemarks.first;
    final parts = <String>[
      if (place.street != null && place.street!.isNotEmpty) place.street!,
      if (place.subLocality != null && place.subLocality!.isNotEmpty)
        place.subLocality!,
      if (place.locality != null && place.locality!.isNotEmpty) place.locality!,
      if (place.administrativeArea != null &&
          place.administrativeArea!.isNotEmpty)
        place.administrativeArea!,
      if (place.postalCode != null && place.postalCode!.isNotEmpty)
        place.postalCode!,
      if (place.country != null && place.country!.isNotEmpty) place.country!,
    ];

    if (parts.isEmpty) {
      return '$latitude, $longitude';
    }

    return parts.join(', ');
  }

  Future<({Position position, String address})>
  getCurrentLocationDetail() async {
    final position = await getCurrentPosition();
    final address = await getAddressFromCoordinates(
      latitude: position.latitude,
      longitude: position.longitude,
    );
    return (position: position, address: address);
  }
}
