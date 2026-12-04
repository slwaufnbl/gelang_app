import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/app_data.dart';
import 'package:gelang_app/data/models.dart';
import 'package:gelang_app/pages/checkout_page.dart';
import 'package:gelang_app/widgets/asset_pic.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  bool _edit = false;

  int get _subtotal => keranjang
      .where((c) => c.selected)
      .fold<int>(0, (s, c) => s + c.desain.harga * c.qty);

  void _checkout() {
    final dipilih = keranjang.where((c) => c.selected).toList();
    if (dipilih.isEmpty) {
      showMsg(context, 'Pilih desain yang mau di-checkout');
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CheckoutPage(items: dipilih)),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  Widget _qty(CartItem c) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: kBrownMid,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () {
              if (c.qty > 1) setState(() => c.qty--);
            },
            child: const Icon(Icons.remove, color: Colors.white, size: 14),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('${c.qty}',
                style: const TextStyle(color: Colors.white, fontSize: 11)),
          ),
          InkWell(
            onTap: () => setState(() => c.qty++),
            child: const Icon(Icons.add, color: Colors.white, size: 14),
          ),
        ],
      ),
    );
  }

  Widget _item(CartItem c) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          DesainImage(c.desain, width: 84, height: 60, radius: 4),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.desain.nama,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600)),
                Text(rupiah(c.desain.harga),
                    style: const TextStyle(fontSize: 10)),
                const SizedBox(height: 6),
                _qty(c),
              ],
            ),
          ),
          if (_edit)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: kBrownMid),
              onPressed: () => setState(() => keranjang.remove(c)),
            )
          else
            Checkbox(
              value: c.selected,
              activeColor: kBrownMid,
              onChanged: (v) => setState(() => c.selected = v ?? false),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            children: [
              Row(
                children: [
                  const BackCircle(),
                  const Spacer(),
                  InkWell(
                    onTap: () => setState(() => _edit = !_edit),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: kBrownMid,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(_edit ? 'Selesai' : 'Edit',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 10)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text('Keranjang',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: kPanel,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: keranjang.isEmpty
                      ? const Center(child: Text('Keranjang kosong'))
                      : ListView.separated(
                          itemCount: keranjang.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, i) => _item(keranjang[i]),
                        ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Text('Subtotal',
                      style: TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Text(rupiah(_subtotal), style: const TextStyle(fontSize: 11)),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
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
        ),
      ),
    );
  }
}