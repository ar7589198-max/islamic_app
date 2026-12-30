import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'surah_detail_page.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});
  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  static const _gold = Color(0xFFD4AF37);
  List<dynamic> _surahs = [];
  List<dynamic> _filtered = [];
  bool _loading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadSurahs();
  }

  Future<void> _loadSurahs() async {
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      final res = await http.get(Uri.parse('https://api.alquran.cloud/v1/surah'));
      final data = jsonDecode(res.body);
      if (res.statusCode == 200 && data['status'] == 'OK') {
        setState(() {
          _surahs = data['data'] ?? [];
          _filtered = List.from(_surahs);
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Gagal mengambil data surah';
          _loading = false;
        });
      }
    } catch (_) {
      setState(() {
        _error = 'Periksa koneksi internet kamu';
        _loading = false;
      });
    }
  }

  void _search(String q) {
    setState(() {
      _filtered = _surahs.where((s) {
        final name = (s['englishName'] ?? '').toString().toLowerCase();
        final trans = (s['englishNameTranslation'] ?? '').toString().toLowerCase();
        return name.contains(q.toLowerCase()) || trans.contains(q.toLowerCase()) || s['number'].toString() == q;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(title: const Text('Al-Qur\'an'), backgroundColor: const Color(0xFF0B2B26)),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: _gold))
          : _error.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error, style: const TextStyle(color: Colors.redAccent)),
                      const SizedBox(height: 12),
                      FilledButton(onPressed: _loadSurahs, child: const Text('Coba Lagi')),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: TextField(
                        onChanged: _search,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Cari surah...',
                          hintStyle: const TextStyle(color: Colors.white54),
                          prefixIcon: const Icon(Icons.search, color: _gold),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.06),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _filtered.length,
                        itemBuilder: (_, i) {
                          final s = _filtered[i];
                          return Card(
                            color: Colors.white.withOpacity(0.04),
                            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: _gold.withOpacity(0.2),
                                child: Text('${s['number']}', style: const TextStyle(color: _gold)),
                              ),
                              title: Text('${s['englishName']} • ${s['name']}',
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              subtitle: Text(
                                '${s['numberOfAyahs']} ayat • ${s['revelationType'] == 'Meccan' ? 'Makkiyah' : 'Madaniyah'}',
                                style: const TextStyle(color: Colors.white54),
                              ),
                              trailing: const Icon(Icons.chevron_right, color: _gold),
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => SurahDetailPage(
                                    surahNumber: s['number'],
                                    surahName: s['englishName'],
                                    arabicName: s['name'],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}
