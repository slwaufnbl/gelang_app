import 'package:flutter/material.dart';
import 'package:gelang_app/core/api.dart';

/// Gambar charm dari database (via server). Kalau gagal dimuat, tampil ikon.
class CharmImage extends StatelessWidget {
  final Produk? produk;
  final double iconSize;
  const CharmImage({super.key, required this.produk, this.iconSize = 28});

  @override
  Widget build(BuildContext context) {
    final fallback = Center(
        child: Icon(Icons.diamond_outlined, size: iconSize, color: Colors.grey));
    final url = Api.gambar(produk?.gambarUrl);
    if (url == null) return fallback;
    return Image.network(
      url,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}