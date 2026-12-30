import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

class AsmaulHusnaPage extends StatelessWidget {
  const AsmaulHusnaPage({super.key});

  static const String _raw =
      'الرَّحْمَنُ|Ar-Rahman|Yang Maha Pengasih;'
      'الرَّحِيمُ|Ar-Rahim|Yang Maha Penyayang;'
      'الْمَلِكُ|Al-Malik|Yang Maha Raja;'
      'الْقُدُّوسُ|Al-Quddus|Yang Maha Suci;'
      'السَّلَامُ|As-Salam|Yang Maha Memberi Kesejahteraan;'
      'الْمُؤْمِنُ|Al-Mu\'min|Yang Maha Memberi Keamanan;'
      'الْمُهَيْمِنُ|Al-Muhaimin|Yang Maha Mengatur;'
      'الْعَزِيزُ|Al-Aziz|Yang Maha Perkasa;'
      'الْجَبَّارُ|Al-Jabbar|Yang Memiliki Mutlak Kegagahan;'
      'الْمُتَكَبِّرُ|Al-Mutakabbir|Yang Maha Megah;'
      'الْخَالِقُ|Al-Khaliq|Yang Maha Pencipta;'
      'الْبَارِئُ|Al-Bari\'|Yang Maha Melepaskan;'
      'الْمُصَوِّرُ|Al-Mushawwir|Yang Maha Membentuk Rupa;'
      'الْغَفَّارُ|Al-Ghaffar|Yang Maha Pengampun;'
      'الْقَهَّارُ|Al-Qahhar|Yang Maha Memaksa;'
      'الْوَهَّابُ|Al-Wahhab|Yang Maha Pemberi Karunia;'
      'الرَّزَّاقُ|Ar-Razzaq|Yang Maha Pemberi Rezeki;'
      'الْفَتَّاحُ|Al-Fattah|Yang Maha Pembuka Rahmat;'
      'الْعَلِيمُ|Al-Alim|Yang Maha Mengetahui;'
      'الْقَابِضُ|Al-Qabidh|Yang Maha Menyempitkan;'
      'الْبَاسِطُ|Al-Basith|Yang Maha Melapangkan;'
      'الْخَافِضُ|Al-Khafidh|Yang Maha Merendahkan;'
      'الرَّافِعُ|Ar-Rafi\'|Yang Maha Meninggikan;'
      'الْمُعِزُّ|Al-Mu\'izz|Yang Maha Memuliakan;'
      'الْمُذِلُّ|Al-Mudzill|Yang Maha Menghinakan;'
      'السَّمِيعُ|As-Sami\'|Yang Maha Mendengar;'
      'الْبَصِيرُ|Al-Bashir|Yang Maha Melihat;'
      'الْحَكَمُ|Al-Hakam|Yang Maha Menetapkan;'
      'الْعَدْلُ|Al-\'Adl|Yang Maha Adil;'
      'اللَّطِيفُ|Al-Lathif|Yang Maha Lembut;'
      'الْخَبِيرُ|Al-Khabir|Yang Maha Mengenal;'
      'الْحَلِيمُ|Al-Halim|Yang Maha Penyantun;'
      'الْعَظِيمُ|Al-\'Azhim|Yang Maha Agung;'
      'الْغَفُورُ|Al-Ghafur|Yang Maha Pemaaf;'
      'الشَّكُورُ|Asy-Syakur|Yang Maha Pembalas Budi;'
      'الْعَلِيُّ|Al-\'Aliy|Yang Maha Tinggi;'
      'الْكَبِيرُ|Al-Kabir|Yang Maha Besar;'
      'الْحَفِيظُ|Al-Hafizh|Yang Maha Memelihara;'
      'الْمُقِيتُ|Al-Muqit|Yang Maha Pemberi Kecukupan;'
      'الْحَسِيبُ|Al-Hasib|Yang Maha Membuat Perhitungan;'
      'الْجَلِيلُ|Al-Jalil|Yang Maha Luhur;'
      'الْكَرِيمُ|Al-Karim|Yang Maha Pemurah;'
      'الرَّقِيبُ|Ar-Raqib|Yang Maha Mengawasi;'
      'الْمُجِيبُ|Al-Mujib|Yang Maha Mengabulkan;'
      'الْوَاسِعُ|Al-Wasi\'|Yang Maha Luas;'
      'الْحَكِيمُ|Al-Hakim|Yang Maha Bijaksana;'
      'الْوَدُودُ|Al-Wadud|Yang Maha Mengasihi;'
      'الْمَجِيدُ|Al-Majid|Yang Maha Mulia;'
      'الْبَاعِثُ|Al-Ba\'its|Yang Maha Membangkitkan;'
      'الشَّهِيدُ|Asy-Syahid|Yang Maha Menyaksikan;'
      'الْحَقُّ|Al-Haqq|Yang Maha Benar;'
      'الْوَكِيلُ|Al-Wakil|Yang Maha Memelihara;'
      'الْقَوِيُّ|Al-Qawiy|Yang Maha Kuat;'
      'الْمَتِينُ|Al-Matin|Yang Maha Kokoh;'
      'الْوَلِيُّ|Al-Waliy|Yang Maha Melindungi;'
      'الْحَمِيدُ|Al-Hamid|Yang Maha Terpuji;'
      'الْمُحْصِي|Al-Muhshi|Yang Maha Menghitung;'
      'الْمُبْدِئُ|Al-Mubdi\'|Yang Maha Memulai;'
      'الْمُعِيدُ|Al-Mu\'id|Yang Maha Mengembalikan Kehidupan;'
      'الْمُحْيِي|Al-Muhyi|Yang Maha Menghidupkan;'
      'الْمُمِيتُ|Al-Mumit|Yang Maha Mematikan;'
      'الْحَيُّ|Al-Hayy|Yang Maha Hidup;'
      'الْقَيُّومُ|Al-Qayyum|Yang Maha Mandiri;'
      'الْوَاجِدُ|Al-Wajid|Yang Maha Penemu;'
      'الْمَاجِدُ|Al-Majid|Yang Maha Mulia;'
      'الْوَاحِدُ|Al-Wahid|Yang Maha Tunggal;'
      'الْأَحَدُ|Al-Ahad|Yang Maha Esa;'
      'الصَّمَدُ|Ash-Shamad|Yang Maha Dibutuhkan;'
      'الْقَادِرُ|Al-Qadir|Yang Maha Menentukan;'
      'الْمُقْتَدِرُ|Al-Muqtadir|Yang Maha Berkuasa;'
      'الْمُقَدِّمُ|Al-Muqaddim|Yang Maha Mendahulukan;'
      'الْمُؤَخِّرُ|Al-Mu\'akhkhir|Yang Maha Mengakhirkan;'
      'الْأَوَّلُ|Al-Awwal|Yang Maha Awal;'
      'الْآخِرُ|Al-Akhir|Yang Maha Akhir;'
      'الظَّاهِرُ|Azh-Zhahir|Yang Maha Nyata;'
      'الْبَاطِنُ|Al-Bathin|Yang Maha Tersembunyi;'
      'الْوَالِي|Al-Wali|Yang Maha Memerintah;'
      'الْمُتَعَالِي|Al-Muta\'ali|Yang Maha Tinggi;'
      'الْبَرُّ|Al-Barr|Yang Maha Penderma;'
      'التَّوَّابُ|At-Tawwab|Yang Maha Penerima Taubat;'
      'الْمُنْتَقِمُ|Al-Muntaqim|Yang Maha Pemberi Balasan;'
      'الْعَفُوُّ|Al-\'Afuw|Yang Maha Pemaaf;'
      'الرَّءُوفُ|Ar-Ra\'uf|Yang Maha Pengasih;'
      'مَالِكُ الْمُلْكِ|Malikul Mulk|Yang Maha Penguasa Kerajaan;'
      'ذُو الْجَلَالِ وَالْإِكْرَامِ|Dzul Jalali wal Ikram|Yang Maha Pemilik Kebesaran dan Kemuliaan;'
      'الْمُقْسِطُ|Al-Muqsith|Yang Maha Pemberi Keadilan;'
      'الْجَامِعُ|Al-Jami\'|Yang Maha Mengumpulkan;'
      'الْغَنِيُّ|Al-Ghaniy|Yang Maha Kaya;'
      'الْمُغْنِي|Al-Mughni|Yang Maha Pemberi Kekayaan;'
      'الْمَانِعُ|Al-Mani\'|Yang Maha Mencegah;'
      'الضَّارُّ|Adh-Dharr|Yang Maha Penimpa Kemudaratan;'
      'النَّافِعُ|An-Nafi\'|Yang Maha Memberi Manfaat;'
      'النُّورُ|An-Nur|Yang Maha Bercahaya;'
      'الْهَادِي|Al-Hadi|Yang Maha Pemberi Petunjuk;'
      'الْبَدِيعُ|Al-Badi\'|Yang Maha Pencipta Tiada Banding;'
      'الْبَاقِي|Al-Baqi|Yang Maha Kekal;'
      'الْوَارِثُ|Al-Warits|Yang Maha Pewaris;'
      'الرَّشِيدُ|Ar-Rasyid|Yang Maha Pandai;'
      'الصَّبُورُ|Ash-Shabur|Yang Maha Sabar';

  @override
  Widget build(BuildContext context) {
    final items = _raw.split(';');
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(title: const Text('Asmaul Husna (99)'), backgroundColor: const Color(0xFF0B2B26)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final parts = items[i].split('|');
          return Card(
            color: Colors.white.withOpacity(0.04),
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFD4AF37).withOpacity(0.2),
                child: Text('${i + 1}', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 12)),
              ),
              title: Text(parts.length > 1 ? parts[1] : '', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(parts.length > 2 ? parts[2] : '', style: const TextStyle(color: Colors.white60)),
              trailing: Text(parts.isNotEmpty ? parts[0] : '', style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }
}

class DoaHarianPage extends StatelessWidget {
  const DoaHarianPage({super.key});

  static const List<Map<String, String>> _doas = [
    {'judul': 'Doa Sebelum Makan', 'arab': 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', 'arti': 'Dengan nama Allah Yang Maha Pengasih lagi Maha Penyayang.'},
    {'judul': 'Doa Sesudah Makan', 'arab': 'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِينَ', 'arti': 'Segala puji bagi Allah yang telah memberi kami makan dan minum serta menjadikan kami sebagai orang Islam.'},
    {'judul': 'Doa Sebelum Tidur', 'arab': 'بِسْمِكَ اللَّهُمَّ أَحْيَا وَبِسْمِكَ أَمُوتُ', 'arti': 'Dengan nama-Mu ya Allah aku hidup dan dengan nama-Mu aku mati.'},
    {'judul': 'Doa Bangun Tidur', 'arab': 'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ', 'arti': 'Segala puji bagi Allah yang menghidupkan kami setelah mematikan kami, dan kepada-Nya kami dikembalikan.'},
    {'judul': 'Doa Masuk Kamar Mandi', 'arab': 'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ', 'arti': 'Ya Allah, aku berlindung kepada-Mu dari godaan setan laki-laki dan perempuan.'},
    {'judul': 'Doa Keluar Kamar Mandi', 'arab': 'غُفْرَانَكَ', 'arti': 'Aku memohon ampunan-Mu (ya Allah).'},
    {'judul': 'Doa Sebelum Belajar', 'arab': 'رَبِّ زِدْنِي عِلْمًا وَارْزُقْنِي فَهْمًا', 'arti': 'Ya Tuhanku, tambahkanlah ilmu kepadaku dan berilah aku pemahaman.'},
    {'judul': 'Doa untuk Orang Tua', 'arab': 'رَبِّ اغْفِرْ لِي وَلِوَالِدَيَّ وَارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا', 'arti': 'Ya Tuhanku, ampunilah aku dan kedua orang tuaku, dan kasihanilah mereka sebagaimana mereka mendidikku di waktu kecil.'},
    {'judul': 'Doa Sebelum Bepergian', 'arab': 'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ', 'arti': 'Maha Suci Allah yang telah menundukkan kendaraan ini untuk kami, padahal kami sebelumnya tidak mampu menguasainya.'},
    {'judul': 'Doa Kebaikan Dunia & Akhirat', 'arab': 'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ', 'arti': 'Ya Tuhan kami, berilah kami kebaikan di dunia dan kebaikan di akhirat, serta lindungilah kami dari azab neraka.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(title: const Text('Doa Harian'), backgroundColor: const Color(0xFF0B2B26)),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: _doas.length,
        itemBuilder: (_, i) {
          final d = _doas[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white.withOpacity(0.04),
              border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(d['judul']!, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 10),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text(d['arab']!, textAlign: TextAlign.right, style: const TextStyle(color: Colors.white, fontSize: 22, height: 1.7)),
                ),
                const SizedBox(height: 8),
                Text(d['arti']!, style: const TextStyle(color: Colors.white60, fontSize: 13, height: 1.5)),
              ],
            ),
          );
        },
      ),
    );
  }
}
