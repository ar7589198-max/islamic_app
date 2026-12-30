import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class PrayerTab extends StatefulWidget {
  const PrayerTab({super.key});
  @override
  State<PrayerTab> createState() => _PrayerTabState();
}

class _PrayerTabState extends State<PrayerTab> {
  static const _gold = Color(0xFFD4AF37);
  String _cityId = '1301';
  String _cityName = 'KOTA JAKARTA';
  Map<String, dynamic> _times = {};
  String _hijri = '';
  bool _loading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();
    _cityId = prefs.getString('city_id') ?? '1301';
    _cityName = prefs.getString('city_name') ?? 'KOTA JAKARTA';
    _fetchTimes();
  }

  Future<void> _fetchTimes() async {
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      final now = DateTime.now();
      final date = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      final res = await http.get(Uri.parse('https://api.myquran.com/v2/sholat/jadwal/$_cityId/$date'));
      final data = jsonDecode(res.body);
      if (res.statusCode == 200 && data['status'] == true) {
        setState(() {
          _times = data['data']['jadwal'] ?? {};
          _cityName = data['data']['lokasi'] ?? _cityName;
          _hijri = _times['tanggal'] ?? '';
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Gagal memuat jadwal salat';
          _loading = false;
        });
      }
    } catch (_) {
      setState(() {
        _error = 'Tidak ada koneksi internet';
        _loading = false;
      });
    }
  }

  Future<void> _changeLocation() async {
    final ctrl = TextEditingController();
    List<dynamic> results = [];
    bool searching = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF0B2B26),
          title: const Text('Ubah Lokasi Kota', style: TextStyle(color: _gold)),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: ctrl,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: 'Cari kota (mis: Bandung)',
                          hintStyle: TextStyle(color: Colors.white54),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.search, color: _gold),
                      onPressed: () async {
                        if (ctrl.text.trim().isEmpty) return;
                        setDialogState(() => searching = true);
                        final res = await http.get(Uri.parse(
                            'https://api.myquran.com/v2/sholat/kota/cari/${Uri.encodeComponent(ctrl.text.trim())}'));
                        final data = jsonDecode(res.body);
                        setDialogState(() {
                          results = data['data'] ?? [];
                          searching = false;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (searching)
                  const CircularProgressIndicator(color: _gold)
                else
                  SizedBox(
                    height: 240,
                    child: ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (_, i) {
                        final item = results[i];
                        return ListTile(
                          title: Text(item['lokasi'] ?? '', style: const TextStyle(color: Colors.white)),
                          onTap: () async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setString('city_id', '${item['id']}');
                            await prefs.setString('city_name', '${item['lokasi']}');
                            if (mounted) {
                              setState(() {
                                _cityId = '${item['id']}';
                                _cityName = '${item['lokasi']}';
                              });
                            }
                            Navigator.pop(ctx);
                            _fetchTimes();
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Imsak', _times['imsak']),
      ('Subuh', _times['subuh']),
      ('Terbit', _times['terbit']),
      ('Dzuhur', _times['dzuhur']),
      ('Ashar', _times['ashar']),
      ('Maghrib', _times['maghrib']),
      ('Isya', _times['isya']),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(
        title: const Text('Jadwal Salat'),
        backgroundColor: const Color(0xFF0B2B26),
        actions: [
          IconButton(icon: const Icon(Icons.edit_location_alt, color: _gold), onPressed: _changeLocation),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: _gold))
          : _error.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error, style: const TextStyle(color: Colors.redAccent)),
                      const SizedBox(height: 12),
                      FilledButton(onPressed: _fetchTimes, child: const Text('Coba Lagi')),
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(colors: [Color(0xFF14532D), Color(0xFF081C15)]),
                        border: Border.all(color: _gold.withOpacity(0.5)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.location_on, color: _gold, size: 30),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(_cityName, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                Text(_hijri, style: const TextStyle(color: Colors.white60, fontSize: 11)),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: _changeLocation,
                            child: const Text('Ubah', style: TextStyle(color: _gold)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...items.map((e) => Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.white.withOpacity(0.04),
                            border: Border.all(color: _gold.withOpacity(0.25)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.access_time, color: _gold, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(e.$1, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
                              ),
                              Text('${e.$2 ?? '--:--'}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                        )),
                  ],
                ),
    );
  }
}
