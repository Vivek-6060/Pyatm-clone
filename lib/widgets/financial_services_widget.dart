import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

class FinancialServicesWidget extends StatelessWidget {
  const FinancialServicesWidget({super.key});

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
              'Financial Services',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 20),
            // Row 1: Loan, ₹21 din SIP, Car Insurance, Save in Gold
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildItem(context, icon: Icons.savings_outlined, label: 'Loan'),
                _buildItem(context, icon: Icons.trending_up_outlined, label: '₹21 din\nSIP'),
                _buildItem(context, icon: Icons.directions_car_outlined, label: 'Car\nInsurance'),
                _buildItemWithDot(context, icon: Icons.grid_view_rounded, label: 'Save in\nGold', dotColor: const Color(0xFFFFB300)),
              ],
            ),
            const SizedBox(height: 18),
            // Row 2: Paytm Postpaid, Stocks, Get Credit Card, View All
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildItem(context, icon: Icons.account_balance_wallet_outlined, label: 'Paytm\nPostpaid'),
                _buildItem(context, icon: Icons.show_chart_outlined, label: 'Stocks'),
                _buildItem(context, icon: Icons.credit_card_outlined, label: 'Get Credit\nCard'),
                _buildItem(context, icon: Icons.apps_outlined, label: 'View All'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Use Expanded so 4 items share the row width evenly — no overflow
  Widget _buildItem(BuildContext context, {required IconData icon, required String label}) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 26),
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

  Widget _buildItemWithDot(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color dotColor,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: Colors.white, size: 26),
                Positioned(
                  top: -3,
                  right: -2,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
                  ),
                ),
              ],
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
