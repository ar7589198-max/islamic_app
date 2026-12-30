import 'package:flutter/material.dart';
import 'prayer_tab.dart';
import 'quran_tab.dart';
import 'prophets_tab.dart';
import 'more_tab.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});
  static const _gold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0B2B26), Color(0xFF14532D)],
                  ),
                  border: Border.all(color: _gold.withOpacity(0.5)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Assalamu\'alaikum 👋',
                        style: TextStyle(color: Colors.white70, fontSize: 14)),
                    SizedBox(height: 6),
                    Text('NUR QURAN',
                        style: TextStyle(
                            color: _gold,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2)),
                    SizedBox(height: 6),
                    Text('Salat, Al-Qur\'an, Kisah Nabi & Doa',
                        style: TextStyle(color: Colors.white60, fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text('Menu Utama',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: [
                  _card(context, Icons.mosque, 'Jadwal Salat', 'Ubah lokasi kota', const PrayerTab()),
                  _card(context, Icons.menu_book, 'Baca Al-Qur\'an', '114 Surah + Terjemah', const QuranTab()),
                  _card(context, Icons.headphones, 'Audio Murattal', 'Dengar Al-Qur\'an', const QuranTab()),
                  _card(context, Icons.auto_stories, 'Kisah 25 Nabi', 'Teladan & hikmah', const ProphetsTab()),
                  _card(context, Icons.fingerprint, 'Tasbih Digital', 'Hitung dzikir', const TasbihPage()),
                  _card(context, Icons.explore, 'Arah Kiblat', 'Panduan arah', const QiblaPage()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(BuildContext context, IconData icon, String title, String sub, Widget page) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.04),
          border: Border.all(color: _gold.withOpacity(0.35)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: _gold, size: 32),
            const SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 2),
            Text(sub,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}
