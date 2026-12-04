import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/data/models.dart';

class AssetPic extends StatelessWidget {
  final String name;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double radius;

  const AssetPic(
    this.name, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.radius = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        'assets/images/$name',
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => Container(
          width: width,
          height: height,
          color: Colors.grey.shade300,
          child: const Icon(Icons.image_not_supported, color: Colors.grey),
        ),
      ),
    );
  }
}

class DesainImage extends StatelessWidget {
  final Desain desain;
  final double? width;
  final double? height;
  final double radius;

  const DesainImage(this.desain,
      {super.key, this.width, this.height, this.radius = 4});

  @override
  Widget build(BuildContext context) {
    if (desain.gambar == null) {
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: kPanel,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: const Icon(Icons.diamond_outlined, color: kBrownMid, size: 32),
      );
    }
    return AssetPic(desain.gambar!,
        width: width, height: height, radius: radius);
  }
}