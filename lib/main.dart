import 'package:flutter/material.dart';
import 'masuk.dart';
import 'hasil.dart';
import 'latar.dart';
import 'notifikasi.dart';

// Menandai apakah warga sudah login (sementara, nanti diganti Firebase)
bool sudahLogin = false;

// ---------- Warna (diambil dari mockup) ----------
const biru = Color(0xFF1D5FBF);
const biruTua = Color(0xFF0B2F5C);
const biruMuda = Color(0xFFDCEBFF);
const krem = Color(0xFFFBF8F1);
const teks = Color(0xFF1B2B27);
const teksPudar = Color(0xFF4F605B);
const oranye = Color(0xFFF26B4E);
const garis = Color(0xFFE4DDCF);

void main() => runApp(const IkemasApp());

class IkemasApp extends StatelessWidget {
  const IkemasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IKEMAS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: biru),
        scaffoldBackgroundColor: krem,
      ),
      // Supaya di browser lebarnya seperti layar ponsel
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9E4D8),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: child,
          ),
        ),
      ),
      home: const BerandaScreen(),
    );
  }
}

// ---------- Data contoh ----------
class Kegiatan {
  final String judul;
  final String info;
  final int kategori;
  const Kegiatan(this.judul, this.info, this.kategori);
}

const namaKategori = [
  'Puskesmas Keliling',
  'Posyandu',
  'Donor Darah',
  'Pemeriksaan Berkala',
];
const ikonKategori = [
  Icons.local_shipping_outlined,
  Icons.groups_outlined,
  Icons.water_drop_outlined,
  Icons.monitor_heart_outlined,
];
const warnaKategori = [
  Color(0xFFDCEBFF),
  Color(0xFFFFE7A3),
  Color(0xFFFFD9CF),
  Color(0xFFE3DDFF),
];

// Isi kartu utama untuk tiap kategori
const heroJudul = [
  'Puskesmas Keliling',
  'Posyandu Balita dan Lansia',
  'Donor Darah bersama PMI',
  'Pemeriksaan Kesehatan Berkala',
];
const heroWaktu = [
  'Sabtu, 28 Nov · 08.00',
  'Selasa, 1 Des · 09.00',
  'Minggu, 13 Des · 08.00',
  'Rabu, 16 Des · 08.00',
];
const heroTempat = [
  'Balai Kelurahan',
  'Posyandu dusun',
  'Balai Kelurahan',
  'Balai Kelurahan',
];

const daftarKegiatan = [
  Kegiatan('Puskesmas Keliling', 'Sabtu, 28 Nov · Balai Kelurahan', 0),
  Kegiatan('Posyandu Balita dan Lansia', 'Selasa, 1 Des · Posyandu dusun', 1),
  Kegiatan('Puskesmas Keliling Dusun 2', 'Sabtu, 12 Des · Balai Dusun 2', 0),
  Kegiatan('Donor Darah bersama PMI', 'Minggu, 13 Des · Balai Kelurahan', 2),
  Kegiatan(
    'Pemeriksaan Kesehatan Berkala',
    'Rabu, 16 Des · Balai Kelurahan',
    3,
  ),
  Kegiatan('Posyandu Remaja', 'Jumat, 18 Des · Balai Kelurahan', 1),
  Kegiatan('Cek Gula dan Tensi Gratis', 'Kamis, 7 Jan · Balai Kelurahan', 3),
  Kegiatan('Donor Darah Pelajar', 'Sabtu, 9 Jan · Balai Kelurahan', 2),
];

// ---------- Layar Beranda ----------
class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  int? kategori; // null = semua kategori
  String cari = '';

  void _bukaDetail(Kegiatan k) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(kegiatan: k)),
    );
  }

  void _bukaMasuk() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MasukScreen()),
    ).then((_) => setState(() {}));
  }

  void _bukaHasil() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => sudahLogin ? const HasilScreen() : const MasukScreen(),
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final q = cari.trim().toLowerCase();
    final tampil = daftarKegiatan.where((k) {
      final cocokKategori = kategori == null || k.kategori == kategori;
      final cocokCari =
          q.isEmpty || '${k.judul} ${k.info}'.toLowerCase().contains(q);
      return cocokKategori && cocokCari;
    }).toList();
    final h = kategori ?? 0;
    final adaFilter = kategori != null || q.isNotEmpty;

    return Scaffold(
      body: LatarBulat(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            children: [
              _header(),
              const SizedBox(height: 14),
              _statusChip(),
              const SizedBox(height: 16),
              _pencarian(),
              const SizedBox(height: 18),
              _kartuUtama(h),
              const SizedBox(height: 18),
              _gridKategori(),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    adaFilter
                        ? '${tampil.length} kegiatan ditemukan'
                        : 'Kegiatan terdekat',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: teks,
                    ),
                  ),
                  if (adaFilter)
                    TextButton(
                      onPressed: () => setState(() {
                        kategori = null;
                        cari = '';
                      }),
                      child: const Text('Hapus filter'),
                    )
                  else
                    const Text(
                      'data contoh',
                      style: TextStyle(fontSize: 12, color: teksPudar),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              if (tampil.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFB9D3F2)),
                  ),
                  child: const Text(
                    'Belum ada kegiatan yang cocok',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              for (final k in tampil) _itemKegiatan(k),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _menuBawah(),
    );
  }

  // ----- bagian-bagian layar -----
  Widget _header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Halo, warga Kalalang',
                style: TextStyle(color: teksPudar),
              ),
              const SizedBox(height: 4),
              Text.rich(
                TextSpan(
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    color: teks,
                  ),
                  children: const [
                    TextSpan(
                      text: 'IKEMAS',
                      style: TextStyle(color: biru),
                    ),
                    TextSpan(text: ' Teman Setia\nKeluarga Sehat'),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: garis, width: 1.5),
          ),
          child: IconButton(
            icon: const Icon(Icons.person_outline, color: biru),
            onPressed: _bukaMasuk,
          ),
        ),
      ],
    );
  }

  Widget _statusChip() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: biruMuda,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF2F80ED),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Online · data terbaru',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: biruTua,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pencarian() {
    OutlineInputBorder garisKotak(Color warna) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: warna, width: 1.5),
    );
    return TextField(
      onChanged: (v) => setState(() => cari = v),
      decoration: InputDecoration(
        hintText: 'Cari kegiatan kesehatan',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        enabledBorder: garisKotak(garis),
        focusedBorder: garisKotak(biru),
      ),
    );
  }

  Widget _kartuUtama(int h) {
    final kegiatan = daftarKegiatan.firstWhere((k) => k.kategori == h);
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: biru,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Positioned(
                right: 0,
                top: 4,
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE7A3),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(ikonKategori[h], size: 40, color: biruTua),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 96),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B82D6),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text(
                        'Berikutnya',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      heroJudul[h],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _barisInfo(Icons.event_outlined, heroWaktu[h]),
                    const SizedBox(height: 6),
                    _barisInfo(Icons.place_outlined, heroTempat[h]),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: oranye,
              foregroundColor: teks,
              shape: const StadiumBorder(),
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            onPressed: () => _bukaDetail(kegiatan),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Lihat detail',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                SizedBox(width: 8),
                Icon(Icons.chevron_right, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _barisInfo(IconData ikon, String isi) {
    return Row(
      children: [
        Icon(ikon, size: 17, color: Colors.white),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            isi,
            style: const TextStyle(color: Colors.white, fontSize: 13.5),
          ),
        ),
      ],
    );
  }

  Widget _gridKategori() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 2.4,
      children: [
        for (int i = 0; i < namaKategori.length; i++) _tileKategori(i),
      ],
    );
  }

  Widget _tileKategori(int i) {
    final dipilih = kategori == i;
    return Material(
      color: dipilih ? biru : Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => setState(() => kategori = dipilih ? null : i),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: dipilih ? biru : const Color(0xFFB9D3F2),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: warnaKategori[i],
                child: Icon(ikonKategori[i], color: biruTua),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  namaKategori[i],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: dipilih ? Colors.white : teks,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _itemKegiatan(Kegiatan k) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => _bukaDetail(k),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFEFE9DC), width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: warnaKategori[k.kategori],
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(ikonKategori[k.kategori], color: biruTua),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        k.judul,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        k.info,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: teksPudar,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: teksPudar),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuBawah() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            color: biruTua,
            borderRadius: BorderRadius.circular(32),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _tabMenu(Icons.home_outlined, 'Beranda', true, () {}),
              _tabMenu(
                sudahLogin ? Icons.description_outlined : Icons.lock_outline,
                'Hasil MCU',
                false,
                _bukaHasil,
              ),
              _tabMenu(Icons.notifications_none, 'Notifikasi', false, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotifikasiScreen()),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabMenu(
    IconData ikon,
    String label,
    bool aktif,
    VoidCallback ditekan,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: ditekan,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: aktif ? biruMuda : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, color: aktif ? biruTua : const Color(0xFFCFE0F5)),
            if (aktif) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: biruTua,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------- Layar Detail ----------
class DetailScreen extends StatefulWidget {
  final Kegiatan kegiatan;
  const DetailScreen({super.key, required this.kegiatan});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool ingatkan = false;

  @override
  Widget build(BuildContext context) {
    final k = widget.kegiatan;
    // info berbentuk "Sabtu, 28 Nov · Balai Kelurahan"
    final bagian = k.info.split(' · ');
    final tanggal = bagian[0];
    final tempat = bagian.length > 1 ? bagian[1] : '-';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail kegiatan'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: LatarBulat(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: biru,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  ikonKategori[k.kategori],
                  size: 56,
                  color: const Color(0xFFFFE7A3),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              k.judul,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 18),
            _kartu(
              Column(
                children: [
                  _baris(Icons.event_outlined, 'Tanggal', tanggal),
                  const SizedBox(height: 14),
                  _baris(Icons.place_outlined, 'Lokasi', tempat),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _kartu(
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ingatkan lewat WhatsApp',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Dapat pesan saat ada info kegiatan baru.',
                          style: TextStyle(fontSize: 13, color: teksPudar),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: ingatkan,
                    onChanged: (v) => setState(() => ingatkan = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: ingatkan ? biruMuda : const Color(0xFFFBF3DC),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                ingatkan
                    ? 'Pengingat aktif. Pesan dikirim ke nomor WhatsApp akun Anda.'
                    : 'Nomor WhatsApp disimpan saat daftar akun.',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartu(Widget isi) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFEFE9DC), width: 1.5),
      ),
      child: isi,
    );
  }

  Widget _baris(IconData ikon, String label, String nilai) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: biruMuda,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(ikon, color: biruTua),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: teksPudar),
              ),
              Text(
                nilai,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
