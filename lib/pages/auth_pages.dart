import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/app_data.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

// ===== Pop out Login =====
// Mengembalikan true kalau user berhasil login.
Future<bool> showLoginDialog(BuildContext context) async {
  final hasil = await showDialog<String>(
    context: context,
    builder: (_) => const LoginDialog(),
  );
  if (!context.mounted) return false;

  if (hasil == 'login') {
    isLoggedIn = true;
    showMsg(context, 'Login berhasil');
    return true;
  }
  if (hasil == 'register') {
    final kembali = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const RegisterPage()),
    );
    if (kembali == true && context.mounted) return showLoginDialog(context);
    return false;
  }
  if (hasil == 'forgot') {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
    );
    if (context.mounted) return showLoginDialog(context);
    return false;
  }
  return false;
}

class LoginDialog extends StatelessWidget {
  const LoginDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Login',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 22),
            const AuthField(hint: 'Email/Username', icon: Icons.email_outlined),
            const SizedBox(height: 12),
            const AuthField(
                hint: 'Password', icon: Icons.lock_outline, obscure: true),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context, 'forgot'),
                child: const Text('Lupa Password ?',
                    style: TextStyle(fontSize: 10)),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 42,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context, 'login'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kBrownMid,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)),
                ),
                child: const Text('Login'),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Belum punya akun? ',
                    style: TextStyle(fontSize: 10)),
                GestureDetector(
                  onTap: () => Navigator.pop(context, 'register'),
                  child: const Text(
                    'Daftar',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: kBrownMid),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ===== Daftar Akun =====
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            children: [
              const Text('Daftar Akun',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 28),
              const AuthField(
                  hint: 'Nama Lengkap', icon: Icons.person_outline),
              const SizedBox(height: 12),
              const AuthField(hint: 'Email', icon: Icons.email_outlined),
              const SizedBox(height: 12),
              const AuthField(
                  hint: 'Password', icon: Icons.lock_outline, obscure: true),
              const SizedBox(height: 12),
              const AuthField(
                  hint: 'Konfirmasi Password',
                  icon: Icons.lock_outline,
                  obscure: true),
              const SizedBox(height: 60),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    showMsg(context, 'Pendaftaran berhasil, silakan login');
                    Navigator.pop(context, true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kBrownMid,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                  ),
                  child: const Text('Daftar'),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Sudah punya akun? ',
                      style: TextStyle(fontSize: 10)),
                  GestureDetector(
                    onTap: () => Navigator.pop(context, true),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: kBrownMid),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== Kerangka halaman Lupa PW / OTP / Reset PW =====
class AuthScaffold extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget body;
  final String buttonText;
  final VoidCallback onButton;

  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.buttonText,
    required this.onButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const Center(child: BackCircle()),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: c.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      Text(title,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(subtitle, style: const TextStyle(fontSize: 10)),
                      const SizedBox(height: 32),
                      body,
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: ElevatedButton(
                          onPressed: onButton,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kBrownMid,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6)),
                          ),
                          child: Text(buttonText),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ===== Lupa Kata Sandi =====
class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Lupa Kata Sandi',
      subtitle: 'Reset kata sandi melalui email anda',
      buttonText: 'Kirim link reset',
      body: const AuthField(
          hint: 'Nomor Telepon', icon: Icons.phone_outlined),
      onButton: () {
        showMsg(context, 'Kode OTP dikirim');
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const OtpPage()),
        );
      },
    );
  }
}

// ===== Kode OTP =====
class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final List<TextEditingController> _ctrl =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focus = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _ctrl) {
      c.dispose();
    }
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  void _verifikasi() {
    if (_ctrl.any((c) => c.text.isEmpty)) {
      showMsg(context, 'Isi 4 digit kode OTP');
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ResetPasswordPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Masukkan Kode OTP',
      subtitle: 'Masukkan Kode OTP yang sudah dikirimkan',
      buttonText: 'Verifikasi',
      onButton: _verifikasi,
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          4,
          (i) => SizedBox(
            width: 52,
            height: 52,
            child: TextField(
              controller: _ctrl[i],
              focusNode: _focus[i],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: kField,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) {
                if (v.isNotEmpty && i < 3) _focus[i + 1].requestFocus();
                if (v.isEmpty && i > 0) _focus[i - 1].requestFocus();
              },
            ),
          ),
        ),
      ),
    );
  }
}

// ===== Reset Password =====
class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Reset Password',
      subtitle: 'Masukkan Password Baru',
      buttonText: 'Kirim Link Reset',
      body: Column(
        children: const [
          AuthField(
              hint: 'Password baru', icon: Icons.lock_outline, obscure: true),
          SizedBox(height: 12),
          AuthField(
              hint: 'Konfirmasi password',
              icon: Icons.lock_outline,
              obscure: true),
        ],
      ),
      onButton: () {
        showMsg(context, 'Password berhasil direset, silakan login');
        Navigator.popUntil(context, (r) => r.isFirst);
      },
    );
  }
}