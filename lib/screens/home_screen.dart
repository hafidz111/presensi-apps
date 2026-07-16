import 'package:flutter/material.dart';
import 'package:mobile_layout/screens/about_screen.dart';
import 'package:mobile_layout/screens/check_in_screen.dart';
import 'package:mobile_layout/screens/check_out_screen.dart';
import 'package:mobile_layout/screens/login_screen.dart';
import 'package:mobile_layout/style/app_colors.dart';
import 'package:mobile_layout/widgets/app_snackbar.dart';
import 'package:mobile_layout/widgets/home_hero_banner.dart';
import 'package:mobile_layout/widgets/loading_button.dart';
import 'package:mobile_layout/widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  final String? token;

  const HomeScreen({super.key, this.token});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            onPressed: () {
              AppSnackBar.info(context, 'Anda sudah keluar dari aplikasi.');
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(
                title: 'Selamat Datang!',
                subtitle: 'Pilih absensi Check In atau Check Out',
                center: true,
              ),
              const SizedBox(height: 24),
              const Expanded(child: HomeHeroBanner()),
              const SizedBox(height: 24),
              LoadingButton(
                label: 'Check In',
                icon: Icons.login,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CheckInScreen(token: token),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              LoadingButton(
                label: 'Check Out',
                icon: Icons.logout,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CheckOutScreen(token: token),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AboutScreen(currentToken: token),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  side: const BorderSide(color: AppColors.primary),
                  foregroundColor: AppColors.primary,
                ),
                child: const Text('Ke Halaman About'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
