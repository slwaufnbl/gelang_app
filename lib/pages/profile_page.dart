import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/pages/desain_saya_page.dart';
import 'package:gelang_app/pages/pesanan_saya_page.dart';
import 'package:gelang_app/pages/profile_extra_pages.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

const _namaUser = 'user123';
const _emailUser = 'user123@example.com';

// ===== Profile =====
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget _menu(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: kBrownMid,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 12),
              Text(label,
                  style: const TextStyle(color: Colors.white, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  void _buka(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          children: [
            const Align(alignment: Alignment.centerLeft, child: BackCircle()),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kBrownLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: kBrownMid, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(_namaUser,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w700)),
                      Text(_emailUser,
                          style: TextStyle(color: Colors.white, fontSize: 9)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _menu(Icons.person, 'Informasi Profil',
                () => _buka(context, const InformasiProfilPage())),
            _menu(Icons.history, 'Riwayat Pencarian',
                () => _buka(context, const RiwayatPencarianPage())),
            _menu(Icons.location_on_outlined, 'Alamat',
                () => _buka(context, const AlamatPage())),
            _menu(Icons.receipt_long_outlined, 'Riwayat Pesanan',
                () => _buka(context, const PesananSayaPage())),
            _menu(Icons.edit_outlined, 'Desain Saya',
                () => _buka(context, const DesainSayaPage())),
            _menu(Icons.star_border, 'Favorit',
                () => _buka(context, const FavoritPage())),
          ],
        ),
      ),
    );
  }
}

// ===== Informasi Profil =====
class InformasiProfilPage extends StatefulWidget {
  const InformasiProfilPage({super.key});

  @override
  State<InformasiProfilPage> createState() => _InformasiProfilPageState();
}

class _InformasiProfilPageState extends State<InformasiProfilPage> {
  final _nama = TextEditingController(text: _namaUser);
  final _lahir = TextEditingController();
  final _gender = TextEditingController();
  final _email = TextEditingController(text: _emailUser);
  final _telp = TextEditingController();

  @override
  void dispose() {
    _nama.dispose();
    _lahir.dispose();
    _gender.dispose();
    _email.dispose();
    _telp.dispose();
    super.dispose();
  }

  Widget _field(String label, TextEditingController c,
      {TextInputType? type}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextField(
        controller: c,
        keyboardType: type,
        style: const TextStyle(color: Colors.white, fontSize: 12),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70, fontSize: 11),
          floatingLabelStyle:
              const TextStyle(color: Colors.white, fontSize: 11),
          filled: true,
          fillColor: kBrownMid,
          isDense: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          children: [
            const Align(alignment: Alignment.centerLeft, child: BackCircle()),
            const SizedBox(height: 4),
            const Center(
              child: Text('Informasi Profil',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 14),
            const Center(
              child: CircleAvatar(
                radius: 28,
                backgroundColor: kPanel,
                child: Icon(Icons.person, color: Colors.white, size: 34),
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: Text(_email.text, style: const TextStyle(fontSize: 9)),
            ),
            const SizedBox(height: 16),
            _field('Nama', _nama),
            _field('Tanggal Lahir', _lahir, type: TextInputType.datetime),
            _field('Jenis Kelamin', _gender),
            _field('E-mail', _email, type: TextInputType.emailAddress),
            _field('Nomor Telephone', _telp, type: TextInputType.phone),
            const SizedBox(height: 40),
            Center(
              child: SizedBox(
                width: 180,
                height: 40,
                child: ElevatedButton(
                  onPressed: () => showMsg(context, 'Perubahan disimpan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kBrownMid,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                  ),
                  child: const Text('Simpan Perubahan',
                      style: TextStyle(fontSize: 11)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}