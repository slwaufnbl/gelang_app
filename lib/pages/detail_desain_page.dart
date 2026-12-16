import 'package:flutter/material.dart';
import 'package:gelang_app/core/api.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/app_data.dart';
import 'package:gelang_app/data/models.dart';
import 'package:gelang_app/pages/builder_page.dart';
import 'package:gelang_app/pages/checkout_page.dart';
import 'package:gelang_app/widgets/asset_pic.dart';
import 'package:gelang_app/widgets/charm_image.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

class DetailDesainPage extends StatefulWidget {
  final Desain desain;
  const DetailDesainPage({super.key, required this.desain});

  @override
  State<DetailDesainPage> createState() => _DetailDesainPageState();
}

class _DetailDesainPageState extends State<DetailDesainPage> {
  Desain get desain => widget.desain;

  @override
  void initState() {
    super.initState();
    // pastikan data charm (gambar) sudah termuat dari server
    if (Api.produk.isEmpty) {
      Api.muatProduk().then((_) {
        if (mounted) setState(() {});
      }).catchError((_) {});
    }
  }

  Produk? _cari(int id) {
    for (final p in Api.produk) {
      if (p.id == id) return p;
    }
    return null;
  }

  void _tambahKeranjang(BuildContext context) {
    final idx = keranjang.indexWhere((c) => c.desain == desain);
    if (idx >= 0) {
      keranjang[idx].qty++;
    } else {
      keranjang.add(CartItem(desain, selected: true));
    }
    showMsg(context, '${desain.nama} masuk keranjang');
  }

  Widget _kotak(Widget child) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: const Center(child: BackCircle()),
        title: const Text('Detail Desain',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_shopping_cart_outlined),
            onPressed: () => _tambahKeranjang(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        children: [
          _kotak(DesainImage(desain,
              width: double.infinity, height: 150, radius: 8)),
          const SizedBox(height: 16),
          const Text('Nama Desain',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(desain.nama, style: const TextStyle(fontSize: 10)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text('Tanggal', style: TextStyle(fontSize: 10)),
              const Spacer(),
              Text(
                  '${DateTime.now().day.toString().padLeft(2, '0')}/'
                  '${DateTime.now().month.toString().padLeft(2, '0')}/'
                  '${DateTime.now().year}',
                  style: const TextStyle(fontSize: 10)),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Charm',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: desain.charmIds
                .map((id) => _kotak(CharmImage(produk: _cari(id), iconSize: 22)))
                .toList(),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Text('Subtotal',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              const Spacer(),
              Text(rupiah(desain.harga), style: const TextStyle(fontSize: 11)),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CheckoutPage(
                    items: [CartItem(desain, selected: true)],
                  ),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: kBrownMid,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Checkout'),
            ),
          ),
        ],
      ),
    );
  }
}