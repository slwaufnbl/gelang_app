class Desain {
  final String nama;
  final String? gambar;
  final int harga;
  final String status;
  final List<int> charmIds;

  const Desain(
    this.nama,
    this.gambar,
    this.harga,
    this.status, {
    this.charmIds = const [],
  });
}

class CartItem {
  final Desain desain;
  int qty;
  bool selected;

  CartItem(
    this.desain, {
    this.qty = 1,
    this.selected = false,
  });
}

class OrderItem {
  final Desain desain;
  final int qty;

  const OrderItem(this.desain, this.qty);
}

class Pesanan {
  final String invoice;
  final DateTime waktu;
  final List<OrderItem> items;
  final int ongkir;
  final int layanan;
  final int? subtotalServer;

  String metode;
  int status;
  DateTime? waktuBayar;

  Pesanan({
    required this.invoice,
    required this.waktu,
    required this.items,
    this.ongkir = 15000,
    this.layanan = 1000,
    this.subtotalServer,
    this.metode = 'QRIS',
    this.status = 0,
    this.waktuBayar,
  });

  int get subtotal =>
      subtotalServer ??
      items.fold<int>(
        0,
        (s, i) => s + i.desain.harga * i.qty,
      );

  int get total => subtotal + ongkir + layanan;

  int get jumlahBarang =>
      items.fold<int>(0, (s, i) => s + i.qty);
}