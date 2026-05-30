import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      leading: Padding(
        padding: const EdgeInsets.only(left: 14.0, top: 6.0, bottom: 6.0),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF3DB08A),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Text(
              'LS',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
      leadingWidth: 56,
      title: GestureDetector(
        onTap: () {
          // Toggle brand header interactively!
          controller.toggleHeaderMode();
        },
        behavior: HitTestBehavior.opaque,
        child: Obx(() {
          final isTeen = controller.isTeenUPI.value;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Wallet Icon with Rupee sign
              Container(
                width: 32,
                height: 32,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2C2F36),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF3F434D), width: 1),
                ),
                child: const Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.folder,
                        color: Color(0xFF8F93A0),
                        size: 22,
                      ),
                      Positioned(
                        bottom: 1.5,
                        child: Text(
                          '₹',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Dynamic double-line Title
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: isTeen
                      ? [
                          Text(
                            'UPI Payments',
                            style: AppTextStyles.appBarTitle(context),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'for teens',
                                style: AppTextStyles.appBarSubTitle(context),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(width: 4),
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF00B0FF),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 8,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ]
                      : [
                          RichText(
                            text: TextSpan(
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                              children: const [
                                TextSpan(
                                  text: 'pay',
                                  style: TextStyle(color: Colors.white),
                                ),
                                TextSpan(
                                  text: 'tm',
                                  style: TextStyle(color: Color(0xFF00B0FF)),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Pocket Money',
                            style: AppTextStyles.appBarSubTitle(context).copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                ),
              ),
            ],
          );
        }),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.search,
            color: Colors.white,
            size: 26,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        const SizedBox(width: 12),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_none,
            color: Colors.white,
            size: 26,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
