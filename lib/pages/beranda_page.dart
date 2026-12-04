import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/app_data.dart';
import 'package:gelang_app/pages/auth_pages.dart';
import 'package:gelang_app/pages/builder_page.dart';
import 'package:gelang_app/pages/cart_page.dart';
import 'package:gelang_app/pages/desain_saya_page.dart';
import 'package:gelang_app/pages/landing_page.dart';
import 'package:gelang_app/pages/profile_page.dart';
import 'package:gelang_app/pages/pesanan_saya_page.dart';
import 'package:gelang_app/widgets/asset_pic.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  Future<void> _mulai(BuildContext context) async {
    if (isLoggedIn) {
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const BuilderPage()));
      return;
    }
    final ok = await showLoginDialog(context);
    if (ok && context.mounted) {
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const BuilderPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        backgroundColor: kBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Beranda',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartPage()),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: kBrownDark),
              child: Text('Menu',
                  style: TextStyle(color: Colors.white, fontSize: 22)),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.collections_bookmark_outlined),
              title: const Text('Desain Saya'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DesainSayaPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart_outlined),
              title: const Text('Keranjang'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CartPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: const Text('Pesanan Saya'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PesananSayaPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                isLoggedIn = false;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LandingPage1()),
                  (r) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          const AssetPic('gelang.png',
              width: double.infinity, height: 170, radius: 6),
          const SizedBox(height: 10),
          const Text(
            'Mulai Rancang Gelangmu',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: () => _mulai(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: kBrownMid,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Mulai'),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Inspirasi Gelang',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
              InkWell(
                onTap: () => showSoon(context, 'Lihat Semua'),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: kBrownMid,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Lihat Semua',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(14),
            ),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.5,
              children: List.generate(
                4,
                (i) => AssetPic('inspirasi${i + 1}.png', fit: BoxFit.contain),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: HomeAiBar(onHome: () {}),
    );
  }
}