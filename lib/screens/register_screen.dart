import 'package:flutter/material.dart';
import 'package:mobile_layout/screens/login_screen.dart';
import 'package:mobile_layout/service/auth_service.dart';
import 'package:mobile_layout/widgets/app_snackbar.dart';
import 'package:mobile_layout/widgets/app_text_field.dart';
import 'package:mobile_layout/widgets/auth_link_row.dart';
import 'package:mobile_layout/widgets/loading_button.dart';
import 'package:mobile_layout/widgets/password_field.dart';
import 'package:mobile_layout/widgets/section_header.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscure = true;
  bool isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> handleRegister() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      AppSnackBar.warning(
        context,
        'Mohon lengkapi data pendaftaran dengan benar.',
      );
      return;
    }

    setState(() => isLoading = true);

    final name = _nameController.text;
    final email = _emailController.text;
    final password = _passwordController.text;

    try {
      final res = await AuthService().register(
        name: name,
        email: email,
        password: password,
      );

      setState(() => isLoading = false);
      if (!mounted) return;

      AppSnackBar.success(context, 'Pendaftaran berhasil. Silakan masuk.');
      if (res.data != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    } catch (e) {
      setState(() => isLoading = false);
      if (!mounted) return;
      AppSnackBar.error(
        context,
        'Pendaftaran gagal: ${e.toString().replaceFirst("Exception: ", "")}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionHeader(
                  title: 'Buat Akun',
                  subtitle: 'Lengkapi data di bawah untuk mendaftar',
                ),
                const SizedBox(height: 28),
                AppTextField(
                  controller: _nameController,
                  label: 'Nama Lengkap',
                  prefixIcon: Icons.person_outline,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    final name = value?.trim() ?? '';
                    if (name.isEmpty) {
                      return 'Nama lengkap wajib diisi';
                    }
                    if (name.length < 3) {
                      return 'Nama minimal 3 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _emailController,
                  label: 'Email',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    if (email.isEmpty) {
                      return 'Email wajib diisi';
                    }
                    if (!email.contains('@') || !email.contains('.')) {
                      return 'Format email belum benar';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                PasswordField(
                  controller: _passwordController,
                  isObscure: _isObscure,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => isLoading ? null : handleRegister(),
                  onToggleVisibility: () {
                    setState(() => _isObscure = !_isObscure);
                  },
                  validator: (value) {
                    final password = value ?? '';
                    if (password.isEmpty) {
                      return 'Kata sandi wajib diisi';
                    }
                    if (password.length < 6) {
                      return 'Kata sandi minimal 6 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 28),
                LoadingButton(
                  label: 'Daftar',
                  isLoading: isLoading,
                  onPressed: handleRegister,
                ),
                const SizedBox(height: 16),
                AuthLinkRow(
                  question: 'Sudah punya akun?',
                  actionLabel: 'Masuk',
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
