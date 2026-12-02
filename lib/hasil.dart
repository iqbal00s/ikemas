import 'package:flutter/material.dart';
import 'main.dart';
import 'latar.dart';

class Pengukuran {
  final String nama;
  final String nilai;
  final bool? normal; // null = tanpa status
  const Pengukuran(this.nama, this.nilai, this.normal);
}

class Hasil {
  final String judul;
  final String tanggal;
  final bool normal;
  final String status;
  final IconData ikon;
  final Color warna;
  final List<Pengukuran> isi;
  const Hasil(
    this.judul,
    this.tanggal,
    this.normal,
    this.status,
    this.ikon,
    this.warna,
    this.isi,
  );
}

const daftarHasil = [
  Hasil(
    'Pemeriksaan Berkala',
    '14 Okt 2026',
    true,
    'Normal',
    Icons.monitor_heart_outlined,
    Color(0xFFE3DDFF),
    [
      Pengukuran('Tekanan darah', '118/76 mmHg', true),
      Pengukuran('Gula darah', '98 mg/dL', true),
      Pengukuran('Berat badan', '58 kg', null),
    ],
  ),
  Hasil(
    'Posyandu Lansia',
    '2 Sep 2026',
    false,
    'Perlu kontrol',
    Icons.groups_outlined,
    Color(0xFFFFE7A3),
    [
      Pengukuran('Tekanan darah', '146/92 mmHg', false),
      Pengukuran('Gula darah', '104 mg/dL', true),
    ],
  ),
];

class HasilScreen extends StatefulWidget {
  const HasilScreen({super.key});

  @override
  State<HasilScreen> createState() => _HasilScreenState();
}

class _HasilScreenState extends State<HasilScreen> {
  // Kartu pertama terbuka, sisanya tertutup
  late final List<bool> terbuka = List.generate(
    daftarHasil.length,
    (i) => i == 0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: const Text(
          'Hasil MCU',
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
            _kartuTersimpan(),
            const SizedBox(height: 18),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Riwayat pemeriksaan',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                Text(
                  'data contoh',
                  style: TextStyle(fontSize: 12, color: teksPudar),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (int i = 0; i < daftarHasil.length; i++) _kartuHasil(i),
            const SizedBox(height: 6),
            const Text(
              'Angka di atas hanya contoh tampilan, bukan hasil pemeriksaan sebenarnya.',
              style: TextStyle(fontSize: 12, color: teksPudar, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuTersimpan() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: biru,
        borderRadius: BorderRadius.circular(28),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: Color(0xFFFFE7A3),
            child: Icon(Icons.check, color: biruTua, size: 28),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tersimpan di ponsel',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Bisa dibuka tanpa internet. Hanya Anda yang melihat halaman ini.',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(bool ok, String isi) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: ok ? biruMuda : const Color(0xFFFFE7A3),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            ok ? Icons.check : Icons.error_outline,
            size: 15,
            color: ok ? biruTua : const Color(0xFF3D2E00),
          ),
          const SizedBox(width: 6),
          Text(
            isi,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: ok ? biruTua : const Color(0xFF3D2E00),
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuHasil(int i) {
    final h = daftarHasil[i];
    final buka = terbuka[i];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xFFEFE9DC), width: 1.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            InkWell(
              onTap: () => setState(() => terbuka[i] = !buka),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: h.warna,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(h.ikon, color: biruTua),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            h.judul,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                h.tanggal,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: teksPudar,
                                ),
                              ),
                              _tag(h.normal, h.status),
                            ],
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: buka ? 0.25 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: const Icon(Icons.chevron_right, color: teksPudar),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: buka
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Column(
                        children: [
                          for (final p in h.isi) _barisUkur(p),
                          const SizedBox(height: 6),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }

  Widget _barisUkur(Pengukuran p) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: garis, width: 1.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              p.nama,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            p.nilai,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          ),
          if (p.normal != null) ...[
            const SizedBox(width: 10),
            _tag(p.normal!, p.normal! ? 'Normal' : 'Kontrol'),
          ],
        ],
      ),
    );
  }
}
