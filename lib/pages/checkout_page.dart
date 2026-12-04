import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/app_data.dart';
import 'package:gelang_app/data/models.dart';
import 'package:gelang_app/pages/payment_pages.dart';
import 'package:gelang_app/widgets/asset_pic.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

class CheckoutPage extends StatefulWidget {
  final List<CartItem> items;
  const CheckoutPage({super.key, required this.items});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  static const int ongkir = 15000;
  String _metode = 'Transfer Bank';

  int get _subtotal =>
      widget.items.fold<int>(0, (s, c) => s + c.desain.harga * c.qty);

  void _checkout() {
    if (widget.items.isEmpty) {
      showMsg(context, 'Tidak ada item untuk di-checkout');
      return;
    }
    final p = buatPesanan(widget.items, _metode);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => KodePembayaranPage(pesanan: p)),
    );
  }

  Widget _itemCard(CartItem c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          DesainImage(c.desain, width: 84, height: 58, radius: 4),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.desain.nama,
                    style: const TextStyle(
                        fontSize: 11, fontWeight: FontWeight.w600)),
                Text('${c.qty} x ${rupiah(c.desain.harga)}',
                    style: const TextStyle(fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metodeBtn(String nama) {
    final aktif = _metode == nama;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SizedBox(
        width: double.infinity,
        height: 40,
        child: ElevatedButton(
          onPressed: () => setState(() => _metode = nama),
          style: ElevatedButton.styleFrom(
            backgroundColor: aktif ? kBrownDark : kBrownMid,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (aktif) const Icon(Icons.check, size: 14),
              if (aktif) const SizedBox(width: 6),
              Text(nama, style: const TextStyle(fontSize: 11)),
            ],
          ),
        ),
      ),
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
        title: const Text('Checkout',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(Icons.location_on_outlined, size: 20),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Aida Rahma',
                              style: TextStyle(
                                  fontSize: 10, fontWeight: FontWeight.w700)),
                          Text('+62 812 3456 7890',
                              style: TextStyle(fontSize: 10)),
                          Text(
                            'Jalan Terusan Sigura-gura no 19 Blok C, Malang, Jawa Timur, 61114',
                            style: TextStyle(fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text('Item Pesanan', style: TextStyle(fontSize: 10)),
                const SizedBox(height: 6),
                ...widget.items.map(_itemCard),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('Metode Pembayaran', style: TextStyle(fontSize: 10)),
          const SizedBox(height: 8),
          _metodeBtn('Transfer Bank'),
          _metodeBtn('QRIS'),
          const SizedBox(height: 12),
          InfoRow('Subtotal', rupiah(_subtotal)),
          InfoRow('Ongkos Kirim', rupiah(ongkir)),
          InfoRow('Total', rupiah(_subtotal + ongkir), bold: true),
          const SizedBox(height: 16),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: _checkout,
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