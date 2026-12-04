import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/widgets/asset_pic.dart';

class DotsIndicator extends StatelessWidget {
  const DotsIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    const colors = [kBrownDark, kBrownMid, kBrownLight];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: colors
          .map((c) => Container(
                width: 22,
                height: 22,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(color: c, shape: BoxShape.circle),
              ))
          .toList(),
    );
  }
}

class BackCircle extends StatelessWidget {
  const BackCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.maybePop(context),
      customBorder: const CircleBorder(),
      child: Container(
        width: 32,
        height: 32,
        decoration:
            const BoxDecoration(color: kBrownMid, shape: BoxShape.circle),
        child: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
      ),
    );
  }
}

class HomeAiBar extends StatelessWidget {
  final VoidCallback onHome;
  const HomeAiBar({super.key, required this.onHome});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kBar,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: onHome,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: kBrownMid,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.home_outlined,
                    color: Colors.white, size: 30),
              ),
            ),
            InkWell(
              onTap: () => showSoon(context, 'ITB AI'),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: kBrownMid,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    AssetPic('itbai.png', width: 28, height: 28, radius: 14),
                    SizedBox(height: 2),
                    Text('ITB AI',
                        style: TextStyle(color: Colors.white, fontSize: 8)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AuthField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscure;

  const AuthField({
    super.key,
    required this.hint,
    required this.icon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(fontSize: 12),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 11, color: Colors.black54),
        prefixIcon: Icon(icon, size: 18, color: Colors.black54),
        filled: true,
        fillColor: kField,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}