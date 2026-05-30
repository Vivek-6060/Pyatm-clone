import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/app_colors.dart';

class RechargeBillsWidget extends StatelessWidget {
  const RechargeBillsWidget({super.key});

  // Two pages of 4 items each, matching the Paytm Recharge carousel
  static const List<List<Map<String, dynamic>>> _pages = [
    [
      {'icon': Icons.credit_card_outlined,            'label': 'Credit Card\nBill'},
      {'icon': Icons.phone_android_outlined,          'label': 'Mobile\nPostpaid'},
      {'icon': Icons.settings_input_antenna_outlined, 'label': 'DTH\nRecharge'},
      {'icon': Icons.receipt_long_outlined,           'label': 'All Bill\nPayments'},
    ],
    [
      {'icon': Icons.smartphone_outlined,             'label': 'Mobile\nRecharge'},
      {'icon': Icons.local_gas_station_outlined,      'label': 'FASTag\nRecharge'},
      {'icon': Icons.bolt_outlined,                   'label': 'Electricity\nBill'},
      {'icon': Icons.account_balance_wallet_outlined, 'label': 'Loan EMI\nPayment'},
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recharge & Bills',
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.2,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'View More',
                      style: GoogleFonts.inter(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.paytmBlue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // ── Swipe Carousel ───────────────────────────────────────
            SizedBox(
              height: 120,
              child: PageView.builder(
                itemCount: _pages.length,
                onPageChanged: controller.updateRechargeCarouselIndex,
                itemBuilder: (context, pageIndex) {
                  final items = _pages[pageIndex];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: items.map((item) {
                        return Expanded(
                          child: _BillItem(
                            icon: item['icon'] as IconData,
                            label: item['label'] as String,
                          ),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
            // ── Page Dots ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 14),
              child: Obx(() {
                final activeIndex = controller.rechargeCarouselIndex.value;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pages.length, (i) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: activeIndex == i ? 18 : 6,
                      height: 4,
                      decoration: BoxDecoration(
                        color: activeIndex == i
                            ? Colors.white.withAlpha(210)
                            : Colors.white.withAlpha(60),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

/// Single grid item with white rounded-square icon background (matching screenshot)
class _BillItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _BillItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // White/light rounded square icon background — matches image 1 exactly
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF252830),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF2F3140), width: 1),
            ),
            child: Center(
              child: Icon(icon, color: const Color(0xFF5B9CF6), size: 26),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
