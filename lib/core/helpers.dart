import 'package:flutter/material.dart';

String rupiah(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp$buf';
}

void showMsg(BuildContext context, String teks) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(teks)));
}

void showSoon(BuildContext context, String nama) =>
    showMsg(context, '$nama segera hadir');
    const List<String> kBulan = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

const List<String> kStatusPesanan = [
  'Dipesan',
  'Diproses',
  'Dikirim',
  'Diterima',
];

String dua(int n) => n.toString().padLeft(2, '0');

String fmtWaktu(DateTime d) =>
    '${d.day} ${kBulan[d.month - 1]} ${d.year}, ${dua(d.hour)}:${dua(d.minute)}';

String fmtTanggal(DateTime d) => '${dua(d.day)}/${dua(d.month)}/${d.year}';