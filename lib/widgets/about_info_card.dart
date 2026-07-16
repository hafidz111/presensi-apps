import 'package:flutter/material.dart';
import 'package:mobile_layout/model/profile_model.dart';
import 'package:mobile_layout/style/app_colors.dart';

class AboutInfoCard extends StatelessWidget {
  const AboutInfoCard({
    super.key,
    required this.appName,
    required this.version,
    required this.isLoading,
    this.profile,
  });

  final String appName;
  final String version;
  final bool isLoading;
  final ProfileData? profile;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 56,
              backgroundImage: AssetImage('assets/images/bird.jpg'),
            ),
            const SizedBox(height: 20),
            Text(
              appName,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Versi $version',
              style: const TextStyle(color: AppColors.textLowEmphasis),
            ),
            const SizedBox(height: 16),
            if (isLoading) ...[
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
            ] else if (profile != null) ...[
              Text(
                profile?.name ?? '',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHighEmphasis,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                profile?.email ?? '',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textMediumEmphasis,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
            ],
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Dikembangkan oleh: Hafidz',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Deskripsi Aplikasi',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textHighEmphasis,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aplikasi absensi digital yang membantu pengguna masuk dan keluar kerja secara mudah. Fitur utama meliputi login, registrasi, check-in dan check-out berbasis lokasi dengan peta, serta informasi profil pengguna. Aplikasi ini dirancang agar proses absensi lebih cepat, akurat, dan praktis.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textMediumEmphasis,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
