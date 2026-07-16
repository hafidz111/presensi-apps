import 'package:flutter/material.dart';
import 'package:mobile_layout/screens/home_screen.dart';
import 'package:mobile_layout/screens/register_screen.dart';
import 'package:mobile_layout/service/auth_service.dart';
import 'package:mobile_layout/widgets/app_snackbar.dart';
import 'package:mobile_layout/widgets/app_text_field.dart';
import 'package:mobile_layout/widgets/auth_link_row.dart';
import 'package:mobile_layout/widgets/loading_button.dart';
import 'package:mobile_layout/widgets/password_field.dart';
import 'package:mobile_layout/widgets/section_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscure = true;
  bool isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> handleLogin() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      AppSnackBar.warning(context, 'Mohon lengkapi data login dengan benar.');
      return;
    }

    setState(() => isLoading = true);
    final email = _emailController.text;
    final password = _passwordController.text;

    try {
      final res = await AuthService().login(email: email, password: password);

      setState(() => isLoading = false);
      if (!mounted) return;

      AppSnackBar.success(context, 'Login berhasil. Selamat datang!');

      if (res.data != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(token: res.data?.token),
          ),
        );
      }
    } catch (e) {
      setState(() => isLoading = false);
      if (!mounted) return;
      AppSnackBar.error(
        context,
        'Login gagal: ${e.toString().replaceFirst("Exception: ", "")}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Masuk')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/images/illustration_login.png',
                    height: 300,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 24),
                const SectionHeader(
                  title: 'Selamat Datang',
                  subtitle: 'Masuk dengan akun Anda',
                  center: true,
                ),
                const SizedBox(height: 28),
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
                  onFieldSubmitted: (_) => isLoading ? null : handleLogin(),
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
                  label: 'Masuk',
                  isLoading: isLoading,
                  onPressed: handleLogin,
                ),
                const SizedBox(height: 16),
                AuthLinkRow(
                  question: 'Belum punya akun?',
                  actionLabel: 'Daftar',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegisterScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
