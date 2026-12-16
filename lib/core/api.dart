import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:gelang_app/data/models.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  @override
  String toString() => message;
}

class Produk {
  final int id;
  final String nama;
  final int harga;
  final int stok;
  final String? gambarUrl;
  final String kategori;
  const Produk(this.id, this.nama, this.harga, this.stok, this.gambarUrl,
      this.kategori);

  factory Produk.fromJson(Map<String, dynamic> j) => Produk(
        (j['id'] as num).toInt(),
        j['name'].toString(),
        (num.parse(j['price'].toString())).toInt(),
        (j['stock'] as num).toInt(),
        j['image_url']?.toString(),
        (j['category_name'] ?? '').toString(),
      );
}

class PesananRingkas {
  final String id;
  final String nama;
  final int total;
  final String status; // Dipesan / Diproses / Dikirim / Diterima / Dibatalkan
  const PesananRingkas(this.id, this.nama, this.total, this.status);
}

class Api {
  // Emulator Android: 10.0.2.2 = laptop. HP asli: ganti IP laptop, mis. http://192.168.1.10:4000
  static const String host = 'http://10.0.2.2:4000';
  // Web admin Next.js (menyajikan gambar /charms/*.png). Harus menyala saat demo.
  static const String hostWeb = 'http://10.0.2.2:3000';

  /// Ubah jalur gambar dari server jadi alamat lengkap yang bisa dibuka emulator.
  static String? gambar(String? u) {
    if (u == null || u.isEmpty) return null;
    if (u.startsWith('http')) return u;
    if (u.startsWith('/api/')) return '$host$u';
    return '$hostWeb$u';
  }

  static String? token;
  static String? namaUser;
  static List<Produk> produk = [];

  static Map<String, String> get _h => {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

  static Future<dynamic> _kirim(Future<http.Response> req) async {
    http.Response r;
    try {
      r = await req.timeout(const Duration(seconds: 10));
    } catch (_) {
      throw ApiException('Tidak bisa terhubung ke server. Pastikan backend sudah jalan.');
    }
    dynamic body;
    try {
      body = r.body.isEmpty ? null : jsonDecode(r.body);
    } catch (_) {}
    if (r.statusCode >= 200 && r.statusCode < 300) return body;
    final msg = (body is Map && body['message'] != null)
        ? body['message'].toString()
        : 'Terjadi kesalahan (${r.statusCode})';
    throw ApiException(msg);
  }

  static Future<void> login(String email, String password) async {
    final b = await _kirim(http.post(Uri.parse('$host/api/auth/login'),
        headers: _h, body: jsonEncode({'email': email, 'password': password})));
    token = b['token'].toString();
    namaUser = b['user']['name'].toString();
  }

  static Future<void> register(String nama, String email, String password) async {
    await _kirim(http.post(Uri.parse('$host/api/auth/register'),
        headers: _h,
        body: jsonEncode({'name': nama, 'email': email, 'password': password})));
  }

  static void logout() {
    token = null;
    namaUser = null;
    produk = [];
  }

  static Future<List<Produk>> muatProduk() async {
    final b = await _kirim(http.get(Uri.parse('$host/api/shop/products'), headers: _h));
    // hanya kategori Charm yang tampil di builder (Tali dll. disaring)
    produk = (b['data'] as List)
        .map((e) => Produk.fromJson(e as Map<String, dynamic>))
        .where((p) => p.kategori.toLowerCase() == 'charm')
        .toList();
    return produk;
  }


/// Mengirim pesanan ke backend dan menyimpan hasil dari database.
static Future<Pesanan> buatPesanan(
  List<CartItem> items,
  String metode, {
  String? address,
}) async {
  for (final c in items) {
    if (c.desain.charmIds.isEmpty) {
      throw ApiException(
        '"${c.desain.nama}" belum bisa dipesan. Buat desain baru lewat Builder.',
      );
    }
  }

  final payload = {
    'payment': metode,
    'address': address,
    'items': items.map((c) => {
      'qty': c.qty,
      'charm_ids': c.desain.charmIds,
    }).toList(),
  };

  final b = await _kirim(
    http.post(
      Uri.parse('$host/api/shop/orders'),
      headers: _h,
      body: jsonEncode(payload),
    ),
  );

  return Pesanan(
    invoice: b['invoice'].toString(),
    waktu: DateTime.now(),
    items: items.map((c) => OrderItem(c.desain, c.qty)).toList(),
    subtotalServer: (b['subtotal'] as num).toInt(),
    ongkir: (b['shipping_cost'] as num).toInt(),
    layanan: (b['service_fee'] as num).toInt(),
    metode: metode,
    status: 0,
  );
}

  static String labelStatus(String s) {
    switch (s) {
      case 'Baru':
        return 'Dipesan';
      case 'Selesai':
        return 'Diterima';
      default:
        return s; // Diproses, Dikirim, Dibatalkan
    }
  }

  static Future<List<PesananRingkas>> pesananSaya() async {
    final b = await _kirim(
        http.get(Uri.parse('$host/api/shop/orders/mine'), headers: _h));
    return (b['data'] as List).map((e) {
      final m = e as Map<String, dynamic>;
      final its = (m['items'] as List);
      final jumlah = its.fold<int>(0, (s, i) => s + (i['qty'] as num).toInt());
      return PesananRingkas(
        '#ORD-${m['id']}',
        'Gelang custom • $jumlah charm',
        (m['grand_total'] as num).toInt(),
        labelStatus(m['status'].toString()),
      );
    }).toList();
  }
}