import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';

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

class SurahDetailPage extends StatefulWidget {
  final int surahNumber;
  final String surahName;
  final String arabicName;
  const SurahDetailPage({
    super.key,
    required this.surahNumber,
    required this.surahName,
    required this.arabicName,
  });
  @override
  State<SurahDetailPage> createState() => _SurahDetailPageState();
}

class _SurahDetailPageState extends State<SurahDetailPage> {
  static const _gold = Color(0xFFD4AF37);
  final AudioPlayer _player = AudioPlayer();
  bool _loading = true;
  bool _playing = false;
  bool _loadingAudio = false;
  String _error = '';
  List<dynamic> _arabicAyahs = [];
  List<dynamic> _indoAyahs = [];

  String get _audioUrl {
    final num3 = widget.surahNumber.toString().padLeft(3, '0');
    return 'https://server8.mp3quran.net/afs/$num3.mp3';
  }

  @override
  void initState() {
    super.initState();
    _loadVerses();
    _player.setReleaseMode(ReleaseMode.stop);
    _player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _playing = state == PlayerState.playing;
        if (state == PlayerState.playing) _loadingAudio = false;
        if (state == PlayerState.stopped || state == PlayerState.completed) {
          _loadingAudio = false;
        }
      });
    });
    _player.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() {
          _playing = false;
          _loadingAudio = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _loadVerses() async {
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      final res = await http.get(Uri.parse(
          'https://api.alquran.cloud/v1/surah/${widget.surahNumber}/editions/quran-uthmani,id.indonesian'));
      final data = jsonDecode(res.body);
      if (res.statusCode == 200 && data['status'] == 'OK') {
        final editions = data['data'] as List;
        setState(() {
          _arabicAyahs = editions[0]['ayahs'] ?? [];
          _indoAyahs = editions[1]['ayahs'] ?? [];
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Gagal memuat ayat';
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

  Future<void> _toggleAudio() async {
    try {
      if (_playing) {
        await _player.pause();
        if (mounted) setState(() => _loadingAudio = false);
      } else if (_player.state == PlayerState.paused) {
        await _player.resume();
        if (mounted) setState(() => _loadingAudio = true);
      } else {
        if (mounted) setState(() => _loadingAudio = true);
        await _player.stop();
        await _player.play(UrlSource(_audioUrl));
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loadingAudio = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memutar audio: $e')),
        );
      }
    }
  }

  Future<void> _stopAudio() async {
    await _player.stop();
    if (mounted) {
      setState(() {
        _playing = false;
        _loadingAudio = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081C15),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B2B26),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.surahName, style: const TextStyle(fontSize: 16, color: Colors.white)),
            Text(widget.arabicName, style: const TextStyle(fontSize: 12, color: _gold)),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0B2B26),
              border: Border(bottom: BorderSide(color: _gold.withOpacity(0.3))),
            ),
            child: Row(
              children: [
                const Icon(Icons.graphic_eq, color: _gold),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Murattal Syaikh Mishary Alafasy',
                          style: TextStyle(color: Colors.white70, fontSize: 12)),
                      if (_loadingAudio)
                        const Text('Memuat audio...',
                            style: TextStyle(color: _gold, fontSize: 10)),
                    ],
                  ),
                ),
                if (_loadingAudio)
                  const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: _gold),
                    ),
                  ),
                IconButton(
                  icon: Icon(_playing ? Icons.pause_circle : Icons.play_circle, color: _gold, size: 36),
                  onPressed: _toggleAudio,
                ),
                IconButton(
                  icon: const Icon(Icons.stop_circle, color: Colors.white54, size: 32),
                  onPressed: _stopAudio,
                ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator(color: _gold))
                : _error.isNotEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(_error, style: const TextStyle(color: Colors.redAccent)),
                            const SizedBox(height: 12),
                            FilledButton(onPressed: _loadVerses, child: const Text('Coba Lagi')),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _arabicAyahs.length,
                        itemBuilder: (_, i) {
                          final ar = _arabicAyahs[i];
                          final idn = i < _indoAyahs.length ? _indoAyahs[i] : null;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Colors.white.withOpacity(0.04),
                              border: Border.all(color: _gold.withOpacity(0.2)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: _gold.withOpacity(0.2),
                                  child: Text('${ar['numberInSurah']}', style: const TextStyle(color: _gold, fontSize: 11)),
                                ),
                                const SizedBox(height: 10),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text(
                                    ar['text'] ?? '',
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(color: Colors.white, fontSize: 22, height: 1.8),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                if (idn != null)
                                  Text(
                                    idn['text'] ?? '',
                                    style: const TextStyle(color: Colors.white60, fontSize: 13, height: 1.5),
                                  ),
                              ],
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
