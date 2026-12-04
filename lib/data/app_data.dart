import 'package:gelang_app/data/models.dart';

// Data disimpan di memori, hilang saat app ditutup.
bool isLoggedIn = false;

final List<Desain> desainSaya = [
  const Desain('Desain 1', 'desain1.png', 220000, 'Tersimpan'),
  const Desain('Desain 2', 'desain2.png', 120000, 'Dipesan'),
  const Desain('Desain 3', 'desain3.png', 120000, 'Tersimpan'),
  const Desain('Desain 4', 'desain4.png', 120000, 'Tersimpan'),
  const Desain('Desain 5', 'desain5.png', 120000, 'Dipesan'),
  const Desain('Desain 6', 'desain6.png', 120000, 'Tersimpan'),
];

final List<CartItem> keranjang = [
  CartItem(desainSaya[0], selected: true),
  CartItem(desainSaya[1]),
  CartItem(desainSaya[2]),
];
// Data contoh pesanan (hilang saat app ditutup)
final List<Pesanan> pesananSaya = [
  Pesanan(
    invoice: 'INV-20261111-042',
    waktu: DateTime(2026, 11, 11, 9, 23),
    items: [OrderItem(desainSaya[0], 1)],
    metode: 'QRIS',
    status: 2,
    waktuBayar: DateTime(2026, 11, 11, 9, 30),
  ),
  Pesanan(
    invoice: 'INV-20261105-031',
    waktu: DateTime(2026, 11, 5, 14, 10),
    items: [OrderItem(desainSaya[1], 1)],
    metode: 'Transfer Bank',
    status: 3,
    waktuBayar: DateTime(2026, 11, 5, 14, 20),
  ),
  Pesanan(
    invoice: 'INV-20261101-024',
    waktu: DateTime(2026, 11, 1, 10, 5),
    items: [OrderItem(desainSaya[2], 1)],
    metode: 'QRIS',
    status: 3,
    waktuBayar: DateTime(2026, 11, 1, 10, 15),
  ),
];

int _urutInvoice = 42;

// Membuat pesanan baru dari item yang di-checkout.
Pesanan buatPesanan(List<CartItem> items, String metode) {
  final now = DateTime.now();
  _urutInvoice++;
  final tgl =
      '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
  final p = Pesanan(
    invoice: 'INV-$tgl-${_urutInvoice.toString().padLeft(3, '0')}',
    waktu: now,
    items: items.map((c) => OrderItem(c.desain, c.qty)).toList(),
    metode: metode,
  );
  pesananSaya.insert(0, p);
  keranjang.removeWhere((c) => items.contains(c));
  return p;
}