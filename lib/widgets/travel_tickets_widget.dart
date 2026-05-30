import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../views/buy_city_bus_ticket_screen.dart';

class TravelTicketsWidget extends StatelessWidget {
  const TravelTicketsWidget({super.key});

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
              'Travel & Tickets',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 20),
            // Travel Category Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTravelItem(
                  context,
                  icon: const Icon(
                    Icons.flight_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                  label: 'Flight',
                  onTap: () {},
                ),
                _buildTravelItem(
                  context,
                  icon: const Icon(
                    Icons.train_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                  label: 'Train',
                  onTap: () {},
                ),
                _buildTravelItem(
                  context,
                  icon: const Icon(
                    Icons.directions_bus_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                  label: 'Bus',
                  onTap: () {},
                ),
                _buildTravelItem(
                  context,
                  icon: const Icon(
                    Icons.hotel_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                  label: 'Hotels',
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Travel Chips Row
            Row(
              children: [
                _buildSubChip(
                  context,
                  icon: const Icon(
                    Icons.directions_bus,
                    color: Colors.white70,
                    size: 14,
                  ),
                  label: 'City Bus',
                  onTap: () => Get.to(() => const BuyCityBusTicketScreen()),
                ),
                const SizedBox(width: 10),
                _buildSubChip(
                  context,
                  icon: const Icon(
                    Icons.airplane_ticket_outlined,
                    color: Colors.white70,
                    size: 14,
                  ),
                  label: 'Travel Pass @ ₹1068',
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTravelItem(
    BuildContext context, {
    required Widget icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 74,
        child: Column(
          children: [
            SizedBox(
              height: 38,
              child: Center(child: icon),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.gridItemLabel(context).copyWith(
                color: const Color(0xE6FFFFFF),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubChip(
    BuildContext context, {
    required Widget icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: const Color(0xFF2C2F36),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.inter(
                color: const Color(0xE6FFFFFF),
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
