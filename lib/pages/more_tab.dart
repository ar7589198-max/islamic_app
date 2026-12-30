import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'ibadah_pages.dart';

class MoreTab extends StatelessWidget {
  const MoreTab({super.key});
  static const _gold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(title: const Text('Menu Ibadah Lainnya'), backgroundColor: const Color(0xFF0B2B26)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _item(context, Icons.fingerprint, 'Tasbih Digital', 'Hitung dzikir', const TasbihPage()),
          _item(context, Icons.menu_book, 'Asmaul Husna', '99 Nama Allah', const AsmaulHusnaPage()),
          _item(context, Icons.volunteer_activism, 'Doa Harian', 'Doa sehari-hari', const DoaHarianPage()),
          _item(context, Icons.explore, 'Arah Kiblat', 'Panduan arah kiblat', const QiblaPage()),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String title, String sub, Widget page) {
    return Card(
      color: Colors.white.withOpacity(0.04),
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: _gold.withOpacity(0.25)),
      ),
      child: ListTile(
        leading: Icon(icon, color: _gold, size: 28),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text(sub, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        trailing: const Icon(Icons.chevron_right, color: _gold),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }
}

class TasbihPage extends StatefulWidget {
  const TasbihPage({super.key});
  @override
  State<TasbihPage> createState() => _TasbihPageState();
}

class _TasbihPageState extends State<TasbihPage> {
  int _count = 0;
  int _target = 33;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(title: const Text('Tasbih Digital'), backgroundColor: const Color(0xFF0B2B26)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [33, 99, 100].map((t) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ChoiceChip(
                    label: Text('$t'),
                    selected: _target == t,
                    onSelected: (_) => setState(() {
                      _target = t;
                      _count = 0;
                    }),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                setState(() {
                  _count++;
                  if (_count >= _target) _count = 0;
                });
              },
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [Color(0xFF14532D), Color(0xFF0B2B26)]),
                  border: Border.all(color: const Color(0xFFD4AF37), width: 3),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFFD4AF37).withOpacity(0.35), blurRadius: 30),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('$_count', style: const TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.bold)),
                      Text('/ $_target', style: const TextStyle(color: Colors.white60, fontSize: 18)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Tap lingkaran untuk berdzikir', style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () => setState(() => _count = 0),
              icon: const Icon(Icons.refresh, color: Color(0xFFD4AF37)),
              label: const Text('Reset', style: TextStyle(color: Color(0xFFD4AF37))),
            ),
          ],
        ),
      ),
    );
  }
}

class QiblaPage extends StatelessWidget {
  const QiblaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(title: const Text('Arah Kiblat'), backgroundColor: const Color(0xFF0B2B26)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.04),
                border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.6), width: 3),
              ),
              child: const Stack(
                alignment: Alignment.center,
                children: [
                  Icon(Icons.explore, color: Color(0xFFD4AF37), size: 150),
                  Positioned(top: 18, child: Text('U', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold))),
                  Positioned(bottom: 18, child: Text('S', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold))),
                  Positioned(left: 18, child: Text('B', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold))),
                  Positioned(right: 18, child: Text('T', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Arah Kiblat Indonesia ≈ 295° (Barat Laut)',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              'Untuk Indonesia, arah kiblat menghadap ke Barat Laut (sekitar 295 derajat dari Utara).',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white60, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
