import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mobile_layout/style/app_colors.dart';

class MyLocationButton extends StatelessWidget {
  const MyLocationButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: isLoading ? null : onPressed,
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.primary,
      icon: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.my_location),
      label: Text(isLoading ? 'Mengambil...' : 'Lokasi Saya'),
    );
  }
}

class LocationMapView extends StatelessWidget {
  const LocationMapView({
    super.key,
    required this.markerId,
    required this.markerPosition,
    required this.isLoadingLocation,
    required this.onMyLocationPressed,
    required this.onMapCreated,
  });

  final String markerId;
  final LatLng markerPosition;
  final bool isLoadingLocation;
  final VoidCallback onMyLocationPressed;
  final void Function(GoogleMapController controller) onMapCreated;

  static const LatLng defaultLatLng = LatLng(-6.200000, 106.816666);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          initialCameraPosition: const CameraPosition(
            target: defaultLatLng,
            zoom: 14,
          ),
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          markers: {
            Marker(markerId: MarkerId(markerId), position: markerPosition),
          },
          onMapCreated: onMapCreated,
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: MyLocationButton(
            isLoading: isLoadingLocation,
            onPressed: onMyLocationPressed,
          ),
        ),
      ],
    );
  }
}
