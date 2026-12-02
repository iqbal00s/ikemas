import 'package:flutter/material.dart';

// Latar belakang dengan bulatan lembut yang bergerak pelan
class LatarBulat extends StatefulWidget {
  final Widget child;
  const LatarBulat({super.key, required this.child});

  @override
  State<LatarBulat> createState() => _LatarBulatState();
}

class _LatarBulatState extends State<LatarBulat>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _bulat(
    double ukuran,
    Color warna, {
    double? kiri,
    double? kanan,
    double? atas,
    double gerak = 14,
  }) {
    return Positioned(
      left: kiri,
      right: kanan,
      top: atas,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = Curves.easeInOut.transform(_c.value);
          return Transform.translate(
            offset: Offset(gerak * 0.7 * t, -gerak * t),
            child: Transform.rotate(
              angle: 0.14 * t,
              child: Container(
                width: ukuran,
                height: ukuran,
                decoration: BoxDecoration(
                  color: warna,
                  borderRadius: BorderRadius.circular(
                    ukuran * (0.42 + 0.08 * t),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.hardEdge,
      children: [
        _bulat(250, const Color(0xFFDCEBFF), kanan: -80, atas: -70),
        _bulat(90, const Color(0xFFFFE7A3), kiri: -30, atas: 330, gerak: 18),
        _bulat(60, const Color(0xFFFFD9CF), kanan: 24, atas: 470, gerak: 10),
        widget.child,
      ],
    );
  }
}
