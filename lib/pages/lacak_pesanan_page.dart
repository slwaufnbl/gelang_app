import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/models.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

class LacakPesananPage extends StatelessWidget {
  final Pesanan pesanan;
  const LacakPesananPage({super.key, required this.pesanan});

  Widget _chip(String teks) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(teks, style: const TextStyle(fontSize: 9)),
    );
  }

  Widget _tombolLacak(BuildContext context) {
    return SizedBox(
      height: 28,
      child: ElevatedButton(
        onPressed: () => showSoon(context, 'Pelacakan kurir'),
        style: ElevatedButton.styleFrom(
          backgroundColor: kBrownMid,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        child: const Text('Lacak', style: TextStyle(fontSize: 9)),
      ),
    );
  }

  Widget _stepper() {
    final status = pesanan.status;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFDDE5E8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: List.generate(4, (i) {
          final capai = i <= status;
          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 2,
                        color: i == 0
                            ? Colors.transparent
                            : (capai ? kBrownMid : Colors.grey),
                      ),
                    ),
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: capai ? kBrownMid : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: capai ? kBrownMid : Colors.grey, width: 1.5),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 2,
                        color: i == 3
                            ? Colors.transparent
                            : (i < status ? kBrownMid : Colors.grey),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(kStatusPesanan[i], style: const TextStyle(fontSize: 9)),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _riwayat(String judul, String waktu) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: const TextStyle(fontSize: 9)),
                Text(waktu, style: const TextStyle(fontSize: 9)),
              ],
            ),
          ),
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = pesanan;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: const Center(child: BackCircle()),
        title: const Text('Lacak Pesanan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('#${p.invoice}',
                          style: const TextStyle(fontSize: 9)),
                      Text('Dipesan ${fmtWaktu(p.waktu)}',
                          style: const TextStyle(fontSize: 9)),
                    ],
                  ),
                ),
                _chip(kStatusPesanan[p.status]),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _stepper(),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.two_wheeler, size: 22, color: kBrownMid),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('LACAK POSISI KURIR',
                          style: TextStyle(
                              fontSize: 9, fontWeight: FontWeight.w700)),
                      Text('Buka tracking langsung di aplikasi GOJEK',
                          style: TextStyle(fontSize: 9)),
                    ],
                  ),
                ),
                _tombolLacak(context),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Riwayat Status',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                _riwayat('Diserahkan ke kurir', '11 Nov 2026, 10:21'),
                _riwayat('Sedang dalam perjalanan', '11 Nov 2026, 11:00'),
                _riwayat('Tiba di alamat tujuan', 'Estimasi Tiba 11:40'),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.circle_outlined, size: 12),
                const SizedBox(width: 8),
                const Text('Budi', style: TextStyle(fontSize: 10)),
                const Spacer(),
                _tombolLacak(context),
              ],
            ),
          ),
        ],
      ),
    );
  }
}