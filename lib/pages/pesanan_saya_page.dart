import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

class _Pesanan {
  final String id;
  final String nama;
  final int total;
  final String status;
  const _Pesanan(this.id, this.nama, this.total, this.status);
}

const _daftar = <_Pesanan>[
  _Pesanan('#GLG-001', 'Gelang Pelangi', 150000, 'Diproses'),
  _Pesanan('#GLG-002', 'Gelang Klasik Coklat', 120000, 'Dikirim'),
  _Pesanan('#GLG-003', 'Gelang Mini Charm', 95000, 'Selesai'),
];

class PesananSayaPage extends StatelessWidget {
  const PesananSayaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackCircle(),
              const SizedBox(height: 8),
              const Text('Pesanan Saya',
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
                  child: ListView.separated(
                    itemCount: _daftar.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final p = _daftar[i];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.id,
                                      style: const TextStyle(fontSize: 10)),
                                  const SizedBox(height: 2),
                                  Text(p.nama,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 2),
                                  Text(rupiah(p.total),
                                      style: const TextStyle(fontSize: 10)),
                                  const SizedBox(height: 6),
                                  Text(p.status,
                                      style: const TextStyle(
                                          fontSize: 10, color: kBrownMid)),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () =>
                                  showMsg(context, 'Lacak ${p.id}'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kBrownMid,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6)),
                              ),
                              child: const Text('Lacak',
                                  style: TextStyle(fontSize: 11)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}