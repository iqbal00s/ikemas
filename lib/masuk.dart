import 'package:flutter/material.dart';
import 'main.dart';
import 'hasil.dart';
import 'latar.dart';

class MasukScreen extends StatefulWidget {
  const MasukScreen({super.key});

  @override
  State<MasukScreen> createState() => _MasukScreenState();
}

class _MasukScreenState extends State<MasukScreen> {
  bool modeDaftar = false;
  bool setujuWa = true;
  bool berhasilMasuk = false;
  final username = TextEditingController();
  final password = TextEditingController();
  final nik = TextEditingController();
  final wa = TextEditingController();

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    nik.dispose();
    wa.dispose();
    super.dispose();
  }

  // Pesan berhasil / gagal (muncul di bagian bawah layar)
  void _pesan(bool ok, String isi) {
    final warnaTeks = ok ? biruTua : const Color(0xFF5A1A0B);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: ok ? biruMuda : const Color(0xFFFFD9CF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          content: Row(
            children: [
              Icon(
                ok ? Icons.check_circle_outline : Icons.error_outline,
                color: warnaTeks,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  isi,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: warnaTeks,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  // Aturan mockup: nama pengguna terisi dan kata sandi minimal 4 karakter
  void _masuk() {
    final ok = username.text.trim().isNotEmpty && password.text.length >= 4;
    if (ok) {
      sudahLogin = true;
      setState(() => berhasilMasuk = true);
      _pesan(true, 'Login berhasil. Selamat datang kembali.');
    } else {
      setState(() => berhasilMasuk = false);
      _pesan(false, 'Login gagal. Nama pengguna atau kata sandi salah.');
    }
  }

  // Aturan mockup: NIK 16 digit, WhatsApp minimal 9 karakter
  void _daftar() {
    final nikOk = RegExp(r'^[0-9]{16}$').hasMatch(nik.text.trim());
    final ok =
        nikOk &&
        wa.text.trim().length >= 9 &&
        username.text.trim().isNotEmpty &&
        password.text.length >= 4;
    if (ok) {
      setState(() {
        modeDaftar = false;
        password.clear();
      });
      _pesan(true, 'Registrasi berhasil. Silakan masuk.');
    } else {
      _pesan(
        false,
        'Registrasi gagal. Periksa NIK 16 digit dan nomor WhatsApp.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'IKEMAS',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.5),
        ),
      ),
      body: LatarBulat(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Masuk untuk melihat\nhasil MCU Anda',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Info kegiatan tetap bisa dibuka tanpa akun.',
              style: TextStyle(color: teksPudar),
            ),
            const SizedBox(height: 18),
            _pilihMode(),
            const SizedBox(height: 18),
            if (!modeDaftar) ..._formMasuk() else ..._formDaftar(),
            if (berhasilMasuk && !modeDaftar) _tombolLihatHasil(),
          ],
        ),
      ),
    );
  }

  Widget _pilihMode() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFFEFE9DC),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          _segmen(
            'Masuk',
            !modeDaftar,
            () => setState(() => modeDaftar = false),
          ),
          _segmen(
            'Daftar',
            modeDaftar,
            () => setState(() {
              modeDaftar = true;
              berhasilMasuk = false;
            }),
          ),
        ],
      ),
    );
  }

  Widget _segmen(String label, bool aktif, VoidCallback ditekan) {
    return Expanded(
      child: GestureDetector(
        onTap: ditekan,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: aktif ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(19),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: aktif ? teks : teksPudar,
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _formMasuk() {
    return [
      _kolom('Nama pengguna', username),
      _kolom('Kata sandi', password, rahasia: true),
      _tombolUtama('Masuk', _masuk),
      const SizedBox(height: 12),
      const Text(
        'Mockup: kata sandi kurang dari 4 karakter dianggap salah.',
        style: TextStyle(fontSize: 12, color: teksPudar),
      ),
    ];
  }

  List<Widget> _formDaftar() {
    return [
      _kolom('NIK (16 digit)', nik, jenis: TextInputType.number),
      _kolom('Nomor WhatsApp', wa, jenis: TextInputType.phone),
      _kolom('Nama pengguna', username),
      _kolom('Kata sandi', password, rahasia: true),
      InkWell(
        onTap: () => setState(() => setujuWa = !setujuWa),
        child: Row(
          children: [
            Icon(
              setujuWa ? Icons.check_box : Icons.check_box_outline_blank,
              color: biru,
              size: 28,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Saya setuju menerima notifikasi lewat WhatsApp',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      _tombolUtama('Daftar', _daftar),
      const SizedBox(height: 12),
      const Text(
        'NIK dicocokkan dengan data yang sudah didaftarkan petugas. Mockup: NIK harus 16 digit.',
        style: TextStyle(fontSize: 12, color: teksPudar),
      ),
    ];
  }

  Widget _kolom(
    String label,
    TextEditingController c, {
    bool rahasia = false,
    TextInputType? jenis,
  }) {
    OutlineInputBorder garisKotak(Color warna) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: warna, width: 1.5),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 7),
          TextField(
            controller: c,
            obscureText: rahasia,
            keyboardType: jenis,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              enabledBorder: garisKotak(garis),
              focusedBorder: garisKotak(biru),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tombolUtama(String label, VoidCallback ditekan) {
    return SizedBox(
      height: 54,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: biru,
          shape: const StadiumBorder(),
        ),
        onPressed: ditekan,
        child: Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }

  Widget _tombolLihatHasil() {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Material(
        color: biru,
        borderRadius: BorderRadius.circular(26),
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HasilScreen()),
          ),
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 23,
                  backgroundColor: Color(0xFFFFE7A3),
                  child: Icon(Icons.description_outlined, color: biruTua),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Lihat hasil MCU',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Hanya Anda yang bisa melihatnya',
                        style: TextStyle(color: Colors.white, fontSize: 12.5),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
