import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

class FreeToolsWidget extends StatelessWidget {
  const FreeToolsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Free Tools',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Horizontal scrolling list
          SizedBox(
            height: 195,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                // Card 1: CIBIL Score
                _buildToolCard(
                  context,
                  gradient: AppColors.cibilGradient,
                  title: 'Check Your\nCIBIL Score',
                  graphic: SizedBox(
                    width: 110,
                    height: 80,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(100, 70),
                          painter: CibilGaugePainter(),
                        ),
                        // 820 Green badge
                        Positioned(
                          top: 15,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF00C853),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '820',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 9.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  onTap: () {},
                ),
                const SizedBox(width: 12),
                
                // Card 2: Gold Price Alerts
                _buildToolCard(
                  context,
                  gradient: AppColors.goldGradient,
                  title: 'Set Gold\nPrice Alerts',
                  graphic: SizedBox(
                    width: 110,
                    height: 80,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(80, 60),
                          painter: GoldBarsPainter(),
                        ),
                        // Green up and red down arrows overlay
                        Positioned(
                          left: 12,
                          bottom: 12,
                          child: Icon(
                            Icons.arrow_downward,
                            color: Colors.red.shade400,
                            size: 18,
                          ),
                        ),
                        Positioned(
                          right: 12,
                          top: 12,
                          child: Icon(
                            Icons.arrow_upward,
                            color: Colors.green.shade400,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                  onTap: () {},
                ),
                const SizedBox(width: 12),
                
                // Card 3: Track Your Spends
                _buildToolCard(
                  context,
                  gradient: AppColors.spendsGradient,
                  title: 'Track Your\nSpends',
                  graphic: Container(
                    width: 110,
                    height: 90,
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildSpendItem(Icons.directions_car_outlined, '₹4600', const Color(0xFFFF8A80)),
                        _buildSpendItem(Icons.lunch_dining_outlined, '₹10,200', const Color(0xFFFFD180)),
                        _buildSpendItem(Icons.shopping_bag_outlined, '₹9569', const Color(0xFF80D8FF)),
                        _buildSpendItem(Icons.local_activity_outlined, '₹5628', const Color(0xFFEA80FC)),
                      ],
                    ),
                  ),
                  onTap: () {},
                ),
                const SizedBox(width: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard(
    BuildContext context, {
    required List<Color> gradient,
    required String title,
    required Widget graphic,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 136,
        padding: const EdgeInsets.all(14.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 10),
            Center(child: graphic),
          ],
        ),
      ),
    );
  }

  Widget _buildSpendItem(IconData icon, String amount, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 4),
        Expanded(
          child: Container(
            height: 4,
            decoration: BoxDecoration(
              color: color.withAlpha(76),
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              widthFactor: 0.6,
              alignment: Alignment.centerLeft,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          amount,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 7.5,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// CIBIL Score gauge meter CustomPainter
class CibilGaugePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2 - 8;

    final rect = Rect.fromCircle(center: center, radius: radius);

    // Track arc
    final bgPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round
      ..color = Colors.white10;

    canvas.drawArc(rect, math.pi, math.pi, false, bgPaint);

    // Colorful Gauge segments (Red -> Orange -> Green)
    final gradPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        colors: [
          Color(0xFFE53935), // Red
          Color(0xFFFFB300), // Orange/Yellow
          Color(0xFF00C853), // Green
        ],
        stops: [0.0, 0.5, 1.0],
      ).createShader(rect);

    canvas.drawArc(rect, math.pi, math.pi * 0.85, false, gradPaint);

    // Drawing the needle
    final needlePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Needle points to score 820 (somewhere in the green segment, about 135 degrees or 3/4 of way)
    const angle = math.pi + (math.pi * 0.78);
    final needleTip = Offset(
      center.dx + (radius - 12) * math.cos(angle),
      center.dy + (radius - 12) * math.sin(angle),
    );

    canvas.drawCircle(center, 4, needlePaint);
    canvas.drawLine(center, needleTip, Paint()..color = Colors.white..strokeWidth = 2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Gold Bars CustomPainter
class GoldBarsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final goldPaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFFFD54F), // Light Gold
          Color(0xFFFFB300), // Rich Amber
          Color(0xFFFF8F00), // Dark Gold
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF4E3606)
      ..strokeWidth = 1.0;

    // Drawing stacked gold brick polygons:
    // Base gold bars
    _drawGoldBar(canvas, Offset(size.width * 0.15, size.height * 0.65), size.width * 0.35, size.height * 0.22, goldPaint, outlinePaint);
    _drawGoldBar(canvas, Offset(size.width * 0.5, size.height * 0.65), size.width * 0.35, size.height * 0.22, goldPaint, outlinePaint);
    // Top center bar
    _drawGoldBar(canvas, Offset(size.width * 0.32, size.height * 0.45), size.width * 0.36, size.height * 0.22, goldPaint, outlinePaint);
  }

  void _drawGoldBar(Canvas canvas, Offset offset, double width, double height, Paint fill, Paint stroke) {
    final path = Path();
    // A nice trapezoid for realistic gold block look:
    path.moveTo(offset.dx + width * 0.1, offset.dy);
    path.lineTo(offset.dx + width * 0.9, offset.dy);
    path.lineTo(offset.dx + width, offset.dy + height);
    path.lineTo(offset.dx, offset.dy + height);
    path.close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
