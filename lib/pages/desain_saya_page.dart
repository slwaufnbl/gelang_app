import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/data/app_data.dart';
import 'package:gelang_app/pages/cart_page.dart';
import 'package:gelang_app/pages/detail_desain_page.dart';
import 'package:gelang_app/widgets/asset_pic.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

class DesainSayaPage extends StatefulWidget {
  const DesainSayaPage({super.key});

  @override
  State<DesainSayaPage> createState() => _DesainSayaPageState();
}

class _DesainSayaPageState extends State<DesainSayaPage> {
  String _cari = '';
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final hasil = desainSaya.where((d) {
      final cocokNama = d.nama.toLowerCase().contains(_cari.toLowerCase());
      final cocokStatus = _filter == 'Semua' || d.status == _filter;
      return cocokNama && cocokStatus;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartPage()),
                  ),
                ),
              ),
              TextField(
                onChanged: (v) => setState(() => _cari = v),
                style: const TextStyle(color: Colors.white, fontSize: 12),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  hintText: 'Cari desain...',
                  hintStyle:
                      const TextStyle(color: Colors.white, fontSize: 12),
                  prefixIcon:
                      const Icon(Icons.search, color: Colors.white, size: 18),
                  filled: true,
                  fillColor: kBrownMid,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                children: ['Semua', 'Tersimpan', 'Dipesan']
                    .map(
                      (f) => InkWell(
                        onTap: () => setState(() => _filter = f),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _filter == f ? kBrownDark : kBrownLight,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(f,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 10)),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: hasil.isEmpty
                    ? const Center(child: Text('Desain tidak ditemukan'))
                    : GridView.builder(
                        itemCount: hasil.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.95,
                        ),
                        itemBuilder: (_, i) {
                          final d = hasil[i];
                          return InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => DetailDesainPage(desain: d)),
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: DesainImage(d,
                                      width: double.infinity, radius: 4),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  width: double.infinity,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2),
                                  color: kPanel,
                                  child: Text(d.nama,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 9)),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: HomeAiBar(
        onHome: () => Navigator.popUntil(context, (r) => r.isFirst),
      ),
    );
  }
}