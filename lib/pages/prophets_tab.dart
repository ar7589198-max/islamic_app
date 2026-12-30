import 'package:flutter/material.dart';

class ProphetsTab extends StatelessWidget {
  const ProphetsTab({super.key});
  static const _gold = Color(0xFFD4AF37);

  static const List<Map<String, String>> _prophets = [
    {'nama': '1. Nabi Adam AS', 'gelar': 'Abul Basyar', 'kisah': 'Manusia pertama yang diciptakan Allah dari tanah. Tinggal di surga bersama Hawa, lalu diturunkan ke bumi setelah memakan buah khuldi, kemudian bertaubat dan diterima taubatnya.'},
    {'nama': '2. Nabi Idris AS', 'gelar': 'Khatibun Nabiyyin', 'kisah': 'Tekun beribadah, pandai menulis, dan menguasai ilmu perbintangan. Diangkat ke langit oleh Allah karena kesalehannya.'},
    {'nama': '3. Nabi Nuh AS', 'gelar': 'Bapak Segala Nabi Kedua', 'kisah': 'Berdakwah 950 tahun. Membuat bahtera besar atas perintah Allah. Kaum yang durhaka ditenggelamkan banjir, pengikut Nuh selamat.'},
    {'nama': '4. Nabi Hud AS', 'gelar': 'Nabi Kaum Ad', 'kisah': 'Diutus kepada kaum Ad yang sombong. Mereka menolak dakwah, lalu Allah mengirim angin kencang yang membinasakan mereka.'},
    {'nama': '5. Nabi Shaleh AS', 'gelar': 'Nabi Kaum Tsamud', 'kisah': 'Diberi mukjizat unta betina dari batu. Kaum Tsamud menyembelih unta itu, lalu Allah menghancurkan mereka dengan gempa dan petir.'},
    {'nama': '6. Nabi Ibrahim AS', 'gelar': 'Khalilullah', 'kisah': 'Menentang penyembahan berhala. Dibakar Raja Namrud namun diselamatkan Allah. Membangun Ka\'bah bersama Nabi Ismail AS.'},
    {'nama': '7. Nabi Luth AS', 'gelar': 'Nabi Kaum Sodom', 'kisah': 'Berdakwah di tengah kaum yang berbuat keji. Kaumnya menolak, lalu Allah menjungkirbalikkan negeri mereka dan menurunkan hujan batu.'},
    {'nama': '8. Nabi Ismail AS', 'gelar': 'Dzabihullah', 'kisah': 'Putra Nabi Ibrahim AS yang patuh. Ikhlas saat diperintahkan disembelih, lalu diganti domba oleh Allah. Membantu membangun Ka\'bah.'},
    {'nama': '9. Nabi Ishaq AS', 'gelar': 'Nabi Bani Israil', 'kisah': 'Putra Nabi Ibrahim AS dari Sarah. Menjadi nenek moyang Bani Israil, dikenal sabar dan penuh keberkahan.'},
    {'nama': '10. Nabi Ya\'qub AS', 'gelar': 'Israil', 'kisah': 'Putra Nabi Ishaq AS, ayah 12 anak termasuk Nabi Yusuf AS. Sangat penyabar dan selalu husnuzan kepada Allah.'},
    {'nama': '11. Nabi Yusuf AS', 'gelar': 'Nabi Tampan & Cerdas', 'kisah': 'Dibuang ke sumur, difitnah, dipenjara, akhirnya menjadi pembesar Mesir karena kebijaksanaan dan takwanya. Kisahnya diabadikan dalam Surah Yusuf.'},
    {'nama': '12. Nabi Ayyub AS', 'gelar': 'Teladan Kesabaran', 'kisah': 'Diuji penyakit kulit lama dan harta habis. Tetap sabar dan bersyukur. Allah menyembuhkannya dan mengembalikan keberkahan berlipat ganda.'},
    {'nama': '13. Nabi Syu\'aib AS', 'gelar': 'Khatibul Anbiya', 'kisah': 'Diutus kepada kaum Madyan yang curang berdagang. Kaumnya menolak, lalu dihukum dengan azab gempa dan suara keras.'},
    {'nama': '14. Nabi Musa AS', 'gelar': 'Kalimullah', 'kisah': 'Membebaskan Bani Israil dari Firaun. Mukjizat tongkat jadi ular dan Laut Merah terbelah atas perintah Allah.'},
    {'nama': '15. Nabi Harun AS', 'gelar': 'Saudara Nabi Musa AS', 'kisah': 'Mendampingi Nabi Musa AS karena kefasihannya berbicara. Setia membantu dakwah di hadapan Firaun.'},
    {'nama': '16. Nabi Dzulkifli AS', 'gelar': 'Nabi yang Sabar', 'kisah': 'Menepati janji, adil memimpin rakyatnya, dan tekun beribadah. Termasuk hamba yang sabar dan saleh.'},
    {'nama': '17. Nabi Daud AS', 'gelar': 'Nabi Bersuara Merdu', 'kisah': 'Dikaruniai suara indah, bisa melunakkan besi, dan mengalahkan Jalut. Kitab Zabur diturunkan kepadanya.'},
    {'nama': '18. Nabi Sulaiman AS', 'gelar': 'Raja Bijaksana', 'kisah': 'Dianugerahi kerajaan luar biasa, dapat berbicara dengan hewan, mengendalikan angin dan jin. Tetap rendah hati dan bersyukur.'},
    {'nama': '19. Nabi Ilyas AS', 'gelar': 'Nabi Bani Israil', 'kisah': 'Menyeru kaumnya berhenti menyembah Ba\'al dan kembali kepada Allah. Kaumnya menolak keras.'},
    {'nama': '20. Nabi Ilyasa\' AS', 'gelar': 'Penerus Nabi Ilyas', 'kisah': 'Melanjutkan dakwah Nabi Ilyas AS. Pemimpin yang adil dan penyayang kepada umatnya.'},
    {'nama': '21. Nabi Yunus AS', 'gelar': 'Dzun Nun', 'kisah': 'Ditelan ikan paus setelah pergi dari kaumnya. Berdoa "La ilaha illa anta subhanaka inni kuntu minadz dzalimin", lalu diselamatkan Allah.'},
    {'nama': '22. Nabi Zakariya AS', 'gelar': 'Ayah Nabi Yahya', 'kisah': 'Berdoa meminta keturunan meski sudah tua. Allah mengabulkannya dengan kelahiran Nabi Yahya AS.'},
    {'nama': '23. Nabi Yahya AS', 'gelar': 'Nabi yang Tegas', 'kisah': 'Diberi hikmah dan kitab sejak muda. Tegas membela kebenaran dan menentang kemungkaran.'},
    {'nama': '24. Nabi Isa AS', 'gelar': 'Ruhullah', 'kisah': 'Lahir tanpa ayah atas kuasa Allah melalui Maryam. Dapat berbicara sejak bayi, menyembuhkan orang buta dan menghidupkan orang mati dengan izin Allah. Kitab Injil diturunkan kepadanya.'},
    {'nama': '25. Nabi Muhammad SAW', 'gelar': 'Khatamun Nabiyyin', 'kisah': 'Nabi terakhir untuk seluruh umat manusia. Menerima wahyu Al-Qur\'an melalui Malaikat Jibril, dikenal Al-Amin, membawa rahmat bagi seluruh alam.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(title: const Text('Kisah 25 Nabi'), backgroundColor: const Color(0xFF0B2B26)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _prophets.length,
        itemBuilder: (_, i) {
          final p = _prophets[i];
          return Card(
            color: Colors.white.withOpacity(0.04),
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: _gold.withOpacity(0.25)),
            ),
            child: ListTile(
              leading: const Icon(Icons.auto_stories, color: _gold),
              title: Text(p['nama']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(p['gelar']!, style: const TextStyle(color: Colors.white54, fontSize: 12)),
              trailing: const Icon(Icons.chevron_right, color: _gold),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: const Color(0xFF0B2B26),
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (_) => DraggableScrollableSheet(
                    expand: false,
                    initialChildSize: 0.7,
                    maxChildSize: 0.92,
                    builder: (_, controller) => SingleChildScrollView(
                      controller: controller,
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p['nama']!, style: const TextStyle(color: _gold, fontSize: 20, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(p['gelar']!, style: const TextStyle(color: Colors.white60, fontSize: 13)),
                          const Divider(color: Colors.white24, height: 24),
                          Text(p['kisah']!, style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.6)),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}.
