import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

class OffersPromotionsWidget extends StatelessWidget {
  const OffersPromotionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: SizedBox(
        height: 165,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left Card: Zero Paperwork
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Right Icon
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        width: 36,
                        height: 36,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2C2F36),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          children: [
                            const Icon(
                              Icons.payment_outlined,
                              color: Colors.white70,
                              size: 18,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Text(
                                '₹',
                                style: GoogleFonts.inter(
                                  color: Colors.yellow.shade400,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Bottom Texts — use Flexible so they never overflow
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Zero paperwork',
                            style: GoogleFonts.inter(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Enjoy up to ₹60,000 credit limit - Get postpaid',
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              fontSize: 10.5,
                              color: AppColors.textSecondary,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Right Cards Column
            Expanded(
              child: Column(
                children: [
                  // Top Card: Gold on Flights
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '₹1000 Gold*',
                                  style: GoogleFonts.inter(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'on Flights',
                                  style: GoogleFonts.inter(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(
                                Icons.flight_takeoff,
                                color: Colors.grey.shade400,
                                size: 22,
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: Icon(
                                  Icons.star,
                                  color: Colors.yellow.shade400,
                                  size: 8,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Bottom Card: Google Play Off
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Upto ₹150 OFF',
                                  style: GoogleFonts.inter(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          CustomPaint(
                            size: const Size(20, 20),
                            painter: GooglePlayIconPainter(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter for Google Play Icon
class GooglePlayIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final path = Path();

    // Red part (Left)
    path.moveTo(0, 0);
    path.lineTo(size.width * 0.5, size.height * 0.5);
    path.lineTo(0, size.height);
    path.close();
    paint.color = const Color(0xFFEA4335);
    canvas.drawPath(path, paint);

    // Blue part (Top)
    path.reset();
    path.moveTo(0, 0);
    path.lineTo(size.width, size.height * 0.5);
    path.lineTo(size.width * 0.5, size.height * 0.5);
    path.close();
    paint.color = const Color(0xFF4285F4);
    canvas.drawPath(path, paint);

    // Green part (Right)
    path.reset();
    path.moveTo(size.width * 0.5, size.height * 0.5);
    path.lineTo(size.width, size.height * 0.5);
    path.lineTo(size.width * 0.5, size.height * 0.5); // Wait, triangle right:
    path.moveTo(size.width * 0.5, size.height * 0.5);
    path.lineTo(size.width, size.height * 0.5);
    path.lineTo(0, size.height); // Let's simplify and make a perfect standard play triangle:
    // Actually, a classic play store logo consists of 4 parts:
    // Let's draw standard play store geometric polygons:
    // Point A (0,0), Point B (0,H), Point C (W, H/2)
    // Left triangle: A(0,0) -> H/2(W*0.4, H*0.5) -> B(0, H)
    // Top triangle: A(0,0) -> C(W, H*0.5) -> H/2(W*0.4, H*0.5)
    // Right triangle: H/2(W*0.4, H*0.5) -> C(W, H*0.5) -> B(0, H)
    // This is close enough. Let's do it cleanly:
    final w = size.width;
    final h = size.height;

    // Triangle 1: Blue (Top)
    path.reset();
    path.moveTo(0, 0);
    path.lineTo(w * 0.5, h * 0.5);
    path.lineTo(w * 0.9, h * 0.1);
    path.close();
    paint.color = const Color(0xFF34A853); // Green

    // Let's paint simple colored sections to make it look exactly like Google Play brand:
    // Green
    path.reset();
    path.moveTo(0, 0);
    path.lineTo(w, h * 0.5);
    path.lineTo(w * 0.5, h * 0.5);
    path.close();
    paint.color = const Color(0xFF4285F4); // Blue
    canvas.drawPath(path, paint);

    // Orange/Yellow
    path.reset();
    path.moveTo(w, h * 0.5);
    path.lineTo(0, h);
    path.lineTo(w * 0.5, h * 0.5);
    path.close();
    paint.color = const Color(0xFFFBBC05); // Yellow
    canvas.drawPath(path, paint);

    // Red (Left-most)
    path.reset();
    path.moveTo(0, 0);
    path.lineTo(w * 0.5, h * 0.5);
    path.lineTo(0, h);
    path.close();
    paint.color = const Color(0xFFEA4335); // Red
    canvas.drawPath(path, paint);

    // Green (Right-most tip)
    path.reset();
    path.moveTo(w * 0.5, h * 0.5);
    path.lineTo(w, h * 0.5);
    path.lineTo(w * 0.8, h * 0.3);
    path.close();
    paint.color = const Color(0xFF34A853);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
