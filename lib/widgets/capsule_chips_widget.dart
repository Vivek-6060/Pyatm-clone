import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

class CapsuleChipsWidget extends StatelessWidget {
  const CapsuleChipsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          // Chip 1: Pocket Money
          _buildChip(
            context,
            icon: const Icon(
              Icons.account_balance_wallet_outlined,
              color: Colors.white70,
              size: 16,
            ),
            label: 'Pocket Money',
            onTap: () {},
          ),
          const SizedBox(width: 8),
          
          // Chip 2: Gold Coins (Reactive via GetX!)
          Obx(() {
            return _buildChip(
              context,
              icon: Container(
                width: 14,
                height: 14,
                decoration: const BoxDecoration(
                  color: Colors.amber,
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.yellow, Colors.orange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              label: 'Gold Coins: ${controller.goldCoinsCount.value}',
              onTap: () {
                controller.incrementGoldCoins();
              },
            );
          }),
          const SizedBox(width: 8),
          
          // Chip 3: UPI Lite: Active
          _buildChip(
            context,
            icon: const Icon(
              Icons.bolt_outlined,
              color: Colors.cyan,
              size: 16,
            ),
            label: 'UPI Lite: Active',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required Widget icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: AppColors.secondaryCardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF2E323E), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 6),
            Text(
              label,
              style: AppTextStyles.chipText(context).copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
