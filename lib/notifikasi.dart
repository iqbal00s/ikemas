import 'package:flutter/material.dart';
import 'main.dart';
import 'hasil.dart';
import 'masuk.dart';
import 'latar.dart';

// Satu notifikasi
class Notif {
  final String judul;
  final String isi;
  final String waktu;
  final bool lewatWa; // true = dikirim juga lewat WhatsApp
  final IconData ikon;
  final Color warna;
  final int aksi; // 0 = tidak ada, 1 = buka hasil MCU, 2 = buka detail kegiatan
  const Notif(
    this.judul,
    this.isi,
    this.waktu,
    this.lewatWa,
    this.ikon,
    this.warna,
    this.aksi,
  );
}

const daftarNotif = [
  Notif(
    'Hasil MCU baru',
    'Hasil pemeriksaan Anda sudah tersedia. Masuk untuk melihatnya.',
    '2 jam lalu',
    true,
    Icons.description_outlined,
    Color(0xFFE3DDFF),
    1,
  ),
  Notif(
    'Info kegiatan baru',
    'Puskesmas Keliling hadir Sabtu, 28 Nov di Balai Kelurahan.',
    'Kemarin',
    true,
    Icons.event_outlined,
    Color(0xFFDCEBFF),
    2,
  ),
  Notif(
    'Login berhasil',
    'Selamat datang kembali di IKEMAS.',
    'Kemarin',
    false,
    Icons.check,
    Color(0xFFDCEBFF),
    0,
  ),
  Notif(
    'Login gagal',
    'Nama pengguna atau kata sandi salah. Coba lagi.',
    'Kemarin',
    false,
    Icons.close,
    Color(0xFFFFD9CF),
    0,
  ),
  Notif(
    'Registrasi gagal',
    'NIK belum terdata. Hubungi petugas kelurahan.',
    '3 hari lalu',
    false,
    Icons.close,
    Color(0xFFFFD9CF),
    0,
  ),
  Notif(
    'Registrasi berhasil',
    'Akun Anda sudah aktif. Silakan masuk.',
    '3 hari lalu',
    false,
    Icons.person_add_alt_1_outlined,
    Color(0xFFDCEBFF),
    0,
  ),
];

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  int filter = 0; // 0 = semua, 1 = lewat WhatsApp, 2 = hanya di aplikasi

  void _bukaAksi(int aksi) {
    if (aksi == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              sudahLogin ? const HasilScreen() : const MasukScreen(),
        ),
      );
    } else if (aksi == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailScreen(kegiatan: daftarKegiatan[0]),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tampil = daftarNotif.where((n) {
      if (filter == 1) return n.lewatWa;
      if (filter == 2) return !n.lewatWa;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: const Text(
          'Notifikasi',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home_outlined, color: biru),
            onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
          ),
        ],
      ),
      body: LatarBulat(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _contohWhatsApp(),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _chip('Semua', 0),
                  _chip('Lewat WhatsApp', 1),
                  _chip('Hanya di aplikasi', 2),
                ],
              ),
            ),
            const SizedBox(height: 14),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Column(
                key: ValueKey(filter),
                children: [for (final n in tampil) _itemNotif(n)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contohWhatsApp() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: biru,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.chat_bubble_outline,
                size: 18,
                color: Color(0xFFCFE0F5),
              ),
              SizedBox(width: 8),
              Text(
                'Contoh pesan WhatsApp',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFCFE0F5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            constraints: const BoxConstraints(maxWidth: 300),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFD9FDD3),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'IKEMAS Kalalang',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: biru,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Ada info kegiatan baru: Puskesmas Keliling, Sabtu 28 Nov. Buka aplikasi IKEMAS untuk detailnya.',
                  style: TextStyle(fontSize: 14, height: 1.4, color: teks),
                ),
                SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '09.12',
                    style: TextStyle(fontSize: 11, color: teksPudar),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, int nilai) {
    final pilih = filter == nilai;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: pilih,
        showCheckmark: false,
        onSelected: (_) => setState(() => filter = nilai),
        selectedColor: biru,
        backgroundColor: Colors.white,
        shape: StadiumBorder(
          side: BorderSide(color: pilih ? biru : garis, width: 1.5),
        ),
        labelStyle: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: pilih ? Colors.white : teks,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      ),
    );
  }

  Widget _itemNotif(Notif n) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: n.aksi == 0 ? null : () => _bukaAksi(n.aksi),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: const Color(0xFFEFE9DC), width: 1.5),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 23,
                  backgroundColor: n.warna,
                  child: Icon(n.ikon, color: biruTua),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.judul,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        n.isi,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: teksPudar,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          _lencana(n.lewatWa),
                          Text(
                            n.waktu,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: teksPudar,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _lencana(bool wa) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: wa ? const Color(0xFFD9FDD3) : const Color(0xFFEFE9DC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        wa ? 'WhatsApp dan aplikasi' : 'Aplikasi',
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
          color: wa ? biruTua : teks,
        ),
      ),
    );
  }
}
