import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

class PromotedWidget extends StatelessWidget {
  const PromotedWidget({super.key});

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
              'Promoted',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 20),
            // Use Expanded on each item to prevent 8px overflow
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPromoItem(context, logo: _FlipkartLogo(), label: 'Flipkart'),
                _buildPromoItem(context, logo: _AjioLogo(), label: 'AJIO'),
                _buildPromoItem(context, logo: _GivaLogo(), label: 'Giva'),
                _buildPromoItem(context, logo: _MyntraLogo(), label: 'Myntra'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoItem(BuildContext context, {required Widget logo, required String label}) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Column(
          children: [
            SizedBox(height: 44, child: Center(child: logo)),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlipkartLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF2874F0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text('F', style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic)),
      ),
    );
  }
}

class _AjioLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(6)),
      child: Text('AJIO', style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
    );
  }
}

class _GivaLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Giva', style: GoogleFonts.inter(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
        Text('.', style: GoogleFonts.inter(color: AppColors.paytmBlue, fontSize: 18, fontWeight: FontWeight.w900)),
      ],
    );
  }
}

class _MyntraLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(color: const Color(0xFFFF3F6C), borderRadius: BorderRadius.circular(8)),
      child: Center(
        child: Text('M', style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
      ),
    );
  }
}
