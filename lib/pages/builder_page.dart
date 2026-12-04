import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/app_data.dart';
import 'package:gelang_app/data/models.dart';
import 'package:gelang_app/pages/desain_saya_page.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

const List<IconData> kCharmIcons = [
  Icons.flag,
  Icons.favorite,
  Icons.star,
  Icons.cake,
  Icons.pets,
  Icons.music_note,
  Icons.local_florist,
  Icons.diamond,
  Icons.sports_esports,
  Icons.coffee,
  Icons.beach_access,
  Icons.camera_alt,
  Icons.emoji_emotions,
  Icons.bolt,
  Icons.cloud,
];

class CharmTile extends StatelessWidget {
  final int index;
  final double iconSize;
  const CharmTile({super.key, required this.index, this.iconSize = 28});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/charm${index + 1}.png',
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Center(
        child: Icon(kCharmIcons[index % kCharmIcons.length],
            size: iconSize, color: kBrownMid),
      ),
    );
  }
}

class BuilderPage extends StatefulWidget {
  const BuilderPage({super.key});

  @override
  State<BuilderPage> createState() => _BuilderPageState();
}

class _BuilderPageState extends State<BuilderPage> {
  static const int jumlahSlot = 12;
  static const int jumlahCharm = 15;
  static const List<Color> warnaRantai = [
    Color(0xFFC9C9C9),
    Color(0xFFD4AF37),
    Color(0xFFB76E79),
  ];
  static const List<String> namaWarna = ['Silver', 'Emas', 'Rose Gold'];
  static const List<String> namaUkuran = ['S', 'M', 'L'];
  static const List<String> namaTab = ['Ukuran', 'Warna', 'Charm'];

  final List<int?> _slots = List<int?>.filled(jumlahSlot, null);
  int _tab = 2;
  int _ukuran = 1;
  int _warna = 0;

  void _tambah(int charm) {
    final i = _slots.indexOf(null);
    if (i == -1) {
      showMsg(context, 'Gelang sudah penuh');
      return;
    }
    setState(() => _slots[i] = charm);
  }

  void _reset() {
    setState(() {
      for (int i = 0; i < _slots.length; i++) {
        _slots[i] = null;
      }
    });
  }

  void _simpan() {
    final jumlah = _slots.where((s) => s != null).length;
    if (jumlah == 0) {
      showMsg(context, 'Pilih minimal satu charm dulu');
      return;
    }
    // Harga contoh: 100.000 + 10.000 per charm
    desainSaya.add(Desain(
      'Desain ${desainSaya.length + 1}',
      null,
      100000 + jumlah * 10000,
      'Tersimpan',
    ));
    showMsg(context, 'Desain disimpan');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DesainSayaPage()),
    );
  }

  Widget _papan() {
    return AspectRatio(
      aspectRatio: 1.5,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFC98A4B),
          borderRadius: BorderRadius.circular(6),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/papan.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox(),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: List.generate(
                      jumlahSlot,
                      (i) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 1),
                          child: AspectRatio(aspectRatio: 1, child: _slot(i)),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _slot(int i) {
    final c = _slots[i];
    return GestureDetector(
      onTap: c == null ? null : () => setState(() => _slots[i] = null),
      child: Container(
        decoration: BoxDecoration(
          color: warnaRantai[_warna],
          borderRadius: BorderRadius.circular(2),
          border: Border.all(color: Colors.black26, width: 0.5),
        ),
        child: c == null ? null : CharmTile(index: c, iconSize: 10),
      ),
    );
  }

  Widget _tabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(3, (i) {
        final aktif = _tab == i;
        return InkWell(
          onTap: () => setState(() => _tab = i),
          child: Container(
            width: 82,
            padding: const EdgeInsets.symmetric(vertical: 7),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: aktif ? kBrownMid : const Color(0xFFB09A92),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(namaTab[i],
                style: const TextStyle(color: Colors.white, fontSize: 11)),
          ),
        );
      }),
    );
  }

  Widget _panel() {
    Widget isi;
    if (_tab == 0) {
      isi = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pilih ukuran gelang',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: List.generate(
              3,
              (i) => ChoiceChip(
                label: Text(namaUkuran[i]),
                selected: _ukuran == i,
                showCheckmark: false,
                selectedColor: kBrownMid,
                labelStyle: TextStyle(
                    color: _ukuran == i ? Colors.white : Colors.black87),
                onSelected: (_) => setState(() => _ukuran = i),
              ),
            ),
          ),
        ],
      );
    } else if (_tab == 1) {
      isi = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pilih warna rantai',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            children: List.generate(
              3,
              (i) => Padding(
                padding: const EdgeInsets.only(right: 18),
                child: InkWell(
                  onTap: () => setState(() => _warna = i),
                  child: Column(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: warnaRantai[i],
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _warna == i ? kBrownDark : Colors.white,
                            width: 3,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(namaWarna[i], style: const TextStyle(fontSize: 10)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    } else {
      isi = GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.25,
        children: List.generate(
          jumlahCharm,
          (i) => InkWell(
            onTap: () => _tambah(i),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
              child: CharmTile(index: i),
            ),
          ),
        ),
      );
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kPanel,
        borderRadius: BorderRadius.circular(12),
      ),
      child: isi,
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
        title: const Text('Rancang Gelangmu',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        children: [
          _papan(),
          const SizedBox(height: 14),
          _tabs(),
          const SizedBox(height: 10),
          _panel(),
        ],
      ),
      bottomNavigationBar: SafeArea(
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
                onTap: _reset,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: kBrownMid,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.refresh, color: Colors.white),
                ),
              ),
              ElevatedButton(
                onPressed: _simpan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kBrownMid,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)),
                ),
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}