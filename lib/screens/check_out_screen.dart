import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mobile_layout/service/auth_service.dart';
import 'package:mobile_layout/service/geo_service.dart';
import 'package:mobile_layout/widgets/address_detail_panel.dart';
import 'package:mobile_layout/widgets/app_snackbar.dart';
import 'package:mobile_layout/widgets/location_map_view.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key, this.token});

  final String? token;

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  final AuthService _authService = AuthService();
  final GeoService _geoService = GeoService();

  GoogleMapController? _mapController;
  LatLng? _currentLatLng;
  String _address = 'Sedang mengambil lokasi...';
  bool _isLoadingLocation = true;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _getMyLocation();
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _getMyLocation() async {
    setState(() => _isLoadingLocation = true);

    try {
      final detail = await _geoService.getCurrentLocationDetail();
      final latLng = LatLng(
        detail.position.latitude,
        detail.position.longitude,
      );

      if (!mounted) return;
      setState(() {
        _currentLatLng = latLng;
        _address = detail.address;
        _isLoadingLocation = false;
      });

      await _mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: latLng, zoom: 16),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoadingLocation = false;
        _address =
            'Gagal mengambil lokasi. Tekan Lokasi Saya untuk mencoba lagi.';
      });
      AppSnackBar.error(context, e.toString().replaceFirst('Exception: ', ''));
    }
  }

  Future<void> _submitCheckOut() async {
    if (_currentLatLng == null) {
      AppSnackBar.warning(context, 'Ambil lokasi Anda terlebih dahulu.');
      return;
    }

    if (widget.token == null || widget.token!.isEmpty) {
      AppSnackBar.error(
        context,
        'Sesi login tidak ditemukan. Silakan masuk ulang.',
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final result = await _authService.checkout(
        lat: _currentLatLng!.latitude,
        lng: _currentLatLng!.longitude,
        address: _address,
        token: widget.token,
      );

      if (!mounted) return;
      setState(() => _isSubmitting = false);
      AppSnackBar.success(context, result.message ?? 'Check-out berhasil.');
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      AppSnackBar.error(context, e.toString().replaceFirst('Exception: ', ''));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final markerPosition = _currentLatLng ?? LocationMapView.defaultLatLng;

    return Scaffold(
      appBar: AppBar(title: const Text('Check Out')),
      body: Column(
        children: [
          Expanded(
            child: LocationMapView(
              markerId: 'check_out_location',
              markerPosition: markerPosition,
              isLoadingLocation: _isLoadingLocation,
              onMyLocationPressed: _getMyLocation,
              onMapCreated: (controller) {
                _mapController = controller;
                if (_currentLatLng != null) {
                  controller.animateCamera(
                    CameraUpdate.newCameraPosition(
                      CameraPosition(target: _currentLatLng!, zoom: 16),
                    ),
                  );
                }
              },
            ),
          ),
          AddressDetailPanel(
            address: _address,
            currentLatLng: _currentLatLng,
            actionLabel: 'Check Out',
            isSubmitting: _isSubmitting,
            onSubmit: _submitCheckOut,
          ),
        ],
      ),
    );
  }
}
