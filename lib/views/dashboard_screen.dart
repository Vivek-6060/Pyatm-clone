import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/app_colors.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/bus_banner_widget.dart';
import '../widgets/capsule_chips_widget.dart';
import '../widgets/do_more_widget.dart';
import '../widgets/financial_services_widget.dart';
import '../widgets/footer_widget.dart';
import '../widgets/free_tools_widget.dart';
import '../widgets/offers_promotions_widget.dart';
import '../widgets/promoted_widget.dart';
import '../widgets/recharge_bills_widget.dart';
import '../widgets/scan_qr_fab.dart';
import '../widgets/travel_tickets_widget.dart';
import '../widgets/upi_transfer_widget.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(),
      body: Stack(
        children: [
          // Scrollable content area
          ListView(
            physics: const BouncingScrollPhysics(),
            children: const [
              // 1. UPI Money Transfer Options
              UpiTransferWidget(),
              
              // 2. Recharge & Bills
              RechargeBillsWidget(),
              
              // 3. Offers & Promotions split card
              OffersPromotionsWidget(),
              
              // 4. Quick status capsule chips
              CapsuleChipsWidget(),
              
              // 5. Promotional Yellow Bus Booking Banner
              BusBannerWidget(),
              
              // 6. Travel & Tickets Section
              TravelTicketsWidget(),
              
              // 7. Financial Services Section
              FinancialServicesWidget(),
              
              // 8. Free Tools Section (Speedometer Gauge, Gold stack)
              FreeToolsWidget(),
              
              // 9. Do More with Paytm Section (Deals, play store)
              DoMoreWidget(),
              
              // 10. Promoted brand offers
              PromotedWidget(),
              
              // 11. Footer credits and referrals
              FooterWidget(),
            ],
          ),
          
          // Sticky Bottom Center Scan QR Floating Button
          const Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ScanQrFab(),
            ),
          ),
        ],
      ),
    );
  }
}
