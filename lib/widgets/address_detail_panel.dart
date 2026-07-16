import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mobile_layout/style/app_colors.dart';
import 'package:mobile_layout/widgets/loading_button.dart';

class AddressDetailPanel extends StatelessWidget {
  const AddressDetailPanel({
    super.key,
    required this.address,
    required this.currentLatLng,
    required this.actionLabel,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final String address;
  final LatLng? currentLatLng;
  final String actionLabel;
  final bool isSubmitting;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.gray200)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Detail Alamat',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textHighEmphasis,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              address,
              style: const TextStyle(
                color: AppColors.textMediumEmphasis,
                height: 1.4,
              ),
            ),
            if (currentLatLng != null) ...[
              const SizedBox(height: 8),
              Text(
                'Koordinat: ${currentLatLng!.latitude.toStringAsFixed(6)}, '
                '${currentLatLng!.longitude.toStringAsFixed(6)}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textLowEmphasis,
                ),
              ),
            ],
            const SizedBox(height: 20),
            LoadingButton(
              label: actionLabel,
              isLoading: isSubmitting,
              onPressed: onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
