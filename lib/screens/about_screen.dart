import 'package:flutter/material.dart';
import 'package:mobile_layout/model/profile_model.dart';
import 'package:mobile_layout/service/auth_service.dart';
import 'package:mobile_layout/widgets/about_info_card.dart';
import 'package:mobile_layout/widgets/app_snackbar.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatefulWidget {
  final String? currentToken;

  const AboutScreen({super.key, this.currentToken});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final AuthService _authService = AuthService();
  ProfileData? _profile;
  bool _isLoading = true;

  String _version = '0.0.0';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
    _loadProfile();
  }

  Future<void> _loadAppInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (!mounted) return;
    setState(() {
      _version = packageInfo.version;
    });
  }

  Future<void> _loadProfile() async {
    setState(() => _isLoading = true);

    try {
      final result = await _authService.getProfile(widget.currentToken);

      if (!mounted) return;
      setState(() {
        _profile = result.data;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackBar.error(
        context,
        'Gagal mendapatkan profile: ${e.toString().replaceFirst("Exception: ", "")}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: AboutInfoCard(
                    appName: 'Presensi Apps',
                    version: _version,
                    isLoading: _isLoading,
                    profile: _profile,
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.home_outlined),
                label: const Text('Kembali ke Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
