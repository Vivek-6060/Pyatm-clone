import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

class DoMoreWidget extends StatelessWidget {
  const DoMoreWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Do More with Paytm',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 20),
            // 4 icons — use Expanded to prevent 8px overflow
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildItem(context, icon: Icons.local_offer_outlined, label: 'Claim\nDeals'),
                _buildItem(context, icon: Icons.card_giftcard_outlined, label: 'Gift\nVouchers'),
                _buildItem(context, icon: Icons.percent_outlined, label: 'Cashback\n& Offers'),
                _buildItem(context, icon: Icons.apps_outlined, label: 'See All\nServices'),
              ],
            ),
            const SizedBox(height: 16),
            // Google Play | 5% Off chip
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: AppColors.secondaryCardBackground,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.divider, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CustomPaint(painter: _GooglePlayPainter()),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Google Play',
                      style: GoogleFonts.inter(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.yellow.shade700,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        '5% Off',
                        style: GoogleFonts.inter(color: Colors.black, fontSize: 9, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, {required IconData icon, required String label}) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // White rounded-square icon background matching the image style
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF252730),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(child: Icon(icon, color: Colors.white, size: 24)),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textGrey,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GooglePlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;

    paint.color = const Color(0xFFEA4335);
    canvas.drawPath(Path()..moveTo(0, 0)..lineTo(w * 0.5, h * 0.5)..lineTo(0, h)..close(), paint);

    paint.color = const Color(0xFF4285F4);
    canvas.drawPath(Path()..moveTo(0, 0)..lineTo(w, h * 0.5)..lineTo(w * 0.5, h * 0.5)..close(), paint);

    paint.color = const Color(0xFFFBBC05);
    canvas.drawPath(Path()..moveTo(w * 0.5, h * 0.5)..lineTo(w, h * 0.5)..lineTo(0, h)..close(), paint);

    paint.color = const Color(0xFF34A853);
    canvas.drawPath(Path()..moveTo(w * 0.5, h * 0.5)..lineTo(w, h * 0.5)..lineTo(w * 0.75, h * 0.35)..close(), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
