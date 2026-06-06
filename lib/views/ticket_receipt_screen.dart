import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class TicketReceiptScreen extends StatefulWidget {
  final String fromStop;
  final String toStop;
  final String passengerCount;
  final int ticketPrice;

  const TicketReceiptScreen({
    super.key,
    required this.fromStop,
    required this.toStop,
    required this.passengerCount,
    required this.ticketPrice,
  });

  @override
  State<TicketReceiptScreen> createState() => _TicketReceiptScreenState();
}

class _TicketReceiptScreenState extends State<TicketReceiptScreen> {
  late int _remainingSeconds;
  Timer? _timer;
  
  bool _isTripDetailsExpanded = false;
  bool _isPaymentDetailsExpanded = false;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = 38 * 60 + 4; // Start at 00:38:04 to match screen references
    _startTimer();
  }

  String _formatStopName(String stop) {
    if (stop == 'Umra Gaam') {
      return 'Umra Gaa...';
    }
    if (stop.startsWith('S.V.N.I.T.')) {
      return 'S.V.N.I.T. B...';
    }
    if (stop.length > 11) {
      return '${stop.substring(0, 11)}...';
    }
    return stop;
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        _timer?.cancel();
      }
    });
  }



  int _getPassengerNumber() {
    final match = RegExp(r'\d+').firstMatch(widget.passengerCount);
    if (match != null) {
      return int.parse(match.group(0)!);
    }
    return 1;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int passengersNum = _getPassengerNumber();
    final int totalFare = passengersNum * widget.ticketPrice;
    
    final h = (_remainingSeconds ~/ 3600).toString().padLeft(2, '0');
    final m = ((_remainingSeconds % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 46,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            width: 56,
            height: 46,
            alignment: Alignment.center,
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 24),
          ),
        ),
        title: RichText(
          text: TextSpan(
            style: GoogleFonts.ubuntu(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.2,
            ),
            children: const [
              TextSpan(
                text: 'pay',
                style: TextStyle(color: Color(0xFF0F265C)),
              ),
              TextSpan(
                text: 'tm',
                style: TextStyle(color: Color(0xFF00B9F5)),
              ),
            ],
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 56,
              height: 46,
              alignment: Alignment.center,
              child: Text(
                'Help',
                style: GoogleFonts.inter(
                  color: const Color(0xFF00B9F5),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(12.0, 4.0, 12.0, 16.0),
          children: [
            // ── Blue Container Card ───────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFE5EEF3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 18),
                  // Circular operator icon
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFE5E7EB), width: 1.0),
                    ),
                    child: CustomPaint(
                      painter: SitilinkLogoPainter(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Stop Progression
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            _formatStopName(widget.fromStop),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Text(
                            '→',
                            style: GoogleFonts.inter(
                              color: Colors.black54,
                              fontSize: 22,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            _formatStopName(widget.toStop),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  
                  // Ticket details subtext
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      '${widget.passengerCount} Ticket',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF6B7280),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  
                  // Passenger Count Pill
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCE6EC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: CustomPaint(
                              painter: PassengerFacePainter(),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$passengersNum',
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Price and Green Verification checkmark
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '₹$totalFare',
                          style: GoogleFonts.inter(
                            color: Colors.black,
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.verified,
                          color: Color(0xFF00C853),
                          size: 26,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  // Success Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      'TICKET BOOKED SUCCESSFULLY',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  
                  // Date and time
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      '04 Jun 2026, 09:25 PM',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF6B7280),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Dotted divider line
                  CustomPaint(
                    size: const Size(double.infinity, 1),
                    painter: DottedLinePainter(),
                  ),
                  const SizedBox(height: 20),
                  
                  // White Validity Card containing both timer & button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF9E6),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFFBE9C7), width: 1.2),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Your ticket is valid for',
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildTimerUnit(h, 'HOURS'),
                              _buildTimerColon(),
                              _buildTimerUnit(m, 'MINUTES'),
                              _buildTimerColon(),
                              _buildTimerUnit(s, 'SECONDS'),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // View tickets blue button
                          Container(
                            width: double.infinity,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0085C3), // Vibrant sky-blue
                              borderRadius: BorderRadius.circular(14), // Rounded capsule
                            ),
                            child: Center(
                              child: Text(
                                'View your Tickets',
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Solid Paytm deep-blue stripe at the bottom edge
                  Container(
                    height: 12,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0F265C), // Dark blue brand accent
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // ── Collapsible Card: Trip Details ────────────────────────
            _buildCollapsibleCard(
              title: 'Trip Details',
              isExpanded: _isTripDetailsExpanded,
              onTap: () {
                setState(() {
                  _isTripDetailsExpanded = !_isTripDetailsExpanded;
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'OPERATOR',
                    style: GoogleFonts.inter(
                      color: Colors.black54,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Surat Sitilink',
                    style: GoogleFonts.inter(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: CustomPaint(
                      size: const Size(double.infinity, 1),
                      painter: DottedLinePainter(color: const Color(0xFFE2E8F0)),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: GoogleFonts.inter(
                            color: Colors.black,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          children: const [
                            TextSpan(text: 'Order ID: '),
                            TextSpan(
                              text: '27121290569',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Clipboard.setData(const ClipboardData(text: '27121290569'));
                          Get.snackbar(
                            'Copied',
                            'Order ID copied to clipboard',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: const Color(0xFF00B9F5),
                            colorText: Colors.white,
                            borderRadius: 8,
                            margin: const EdgeInsets.all(12),
                            duration: const Duration(seconds: 2),
                          );
                        },
                        child: Text(
                          'copy',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF00B9F5),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'For any queries regarding QR Ticket, please contact Surat Sitilink with Order Id.',
                    style: GoogleFonts.inter(
                      color: Colors.black54,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // ── Collapsible Card: Payment Details ─────────────────────
            _buildCollapsibleCard(
              title: 'Payment Details',
              isExpanded: _isPaymentDetailsExpanded,
              onTap: () {
                setState(() {
                  _isPaymentDetailsExpanded = !_isPaymentDetailsExpanded;
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FARE BREAKUP',
                    style: GoogleFonts.inter(
                      color: Colors.black54,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$passengersNum X Adult',
                        style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '₹$totalFare',
                        style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: CustomPaint(
                      size: const Size(double.infinity, 1),
                      painter: DottedLinePainter(color: const Color(0xFFE2E8F0)),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '₹$totalFare',
                        style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: CustomPaint(
                      size: const Size(double.infinity, 1),
                      painter: DottedLinePainter(color: const Color(0xFFE2E8F0)),
                    ),
                  ),
                  Text(
                    'PAYMENT MODE',
                    style: GoogleFonts.inter(
                      color: Colors.black54,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'UPI Linked Bank Account',
                        style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '₹$totalFare',
                        style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Transaction ID: 207698139050',
                    style: GoogleFonts.inter(
                      color: Colors.black54,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: EdgeInsets.only(
          left: 45,
          right: 45,
          bottom: 16 + MediaQuery.of(context).padding.bottom,
          top: 8,
        ),
        child: Container(
          height: 58,
          decoration: BoxDecoration(
            color: const Color(0xFF081329), // Dark navy/black
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildBottomNavItem(icon: Icons.home_outlined, label: 'Home'),
              _buildBottomNavItem(icon: Icons.card_giftcard_outlined, label: 'Cashback'),
              _buildBottomNavItem(icon: Icons.call_outlined, label: 'Help'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimerUnit(String digits, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          digits,
          style: GoogleFonts.inter(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.inter(
            color: const Color(0xFF6B7280),
            fontSize: 8.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildTimerColon() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            ':',
            style: GoogleFonts.inter(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12), // Push colon up to align with center of digits
        ],
      ),
    );
  }

  Widget _buildCollapsibleCard({
    required String title,
    required bool isExpanded,
    required VoidCallback onTap,
    required Widget child,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Icon(
                  isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                  color: Colors.black54,
                  size: 20,
                ),
              ],
            ),
            if (isExpanded) ...[
              const SizedBox(height: 14),
              child,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
  }) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(height: 3),
          Text(
            label,
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Painter for Surat Sitilink circular logo
class SitilinkLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Draw "sitilink" text
    final textSpan = TextSpan(
      text: 'sitilink',
      style: GoogleFonts.ubuntu(
        color: const Color(0xFF0F265C), // Dark blue
        fontSize: size.width * 0.165,
        fontWeight: FontWeight.w900,
        fontStyle: FontStyle.italic,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    
    final double logoSize = size.width * 0.22;
    const double spacing = 3.0;
    final double totalWidth = logoSize + spacing + textPainter.width;
    
    final double startX = (size.width - totalWidth) / 2;
    final double logoY = (size.height - logoSize) / 2;
    final double textY = (size.height - textPainter.height) / 2;
    
    // 1. Draw red circle for the logo mark
    paint.color = const Color(0xFFD32F2F); // Red
    final Rect logoRect = Rect.fromLTWH(startX, logoY, logoSize, logoSize);
    canvas.drawOval(logoRect, paint);
    
    // 2. Draw a white curved swoosh / stylized 'S' through the red circle
    final swooshPath = Path();
    final double cx = startX + logoSize / 2;
    final double cy = logoY + logoSize / 2;
    
    swooshPath.moveTo(startX, cy + logoSize * 0.2);
    swooshPath.quadraticBezierTo(cx, cy + logoSize * 0.4, startX + logoSize, cy - logoSize * 0.1);
    swooshPath.lineTo(startX + logoSize, cy + logoSize * 0.1);
    swooshPath.quadraticBezierTo(cx, cy + logoSize * 0.5, startX, cy + logoSize * 0.35);
    swooshPath.close();
    
    paint.color = Colors.white;
    canvas.drawPath(swooshPath, paint);
    
    // 3. Paint the text
    textPainter.paint(canvas, Offset(startX + logoSize + spacing, textY));
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Painter for passenger face illustration (Orange/brown shirt + clean hair)
class PassengerFacePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    final cx = size.width / 2;
    final cy = size.height / 2;
    
    // Neck
    paint.color = const Color(0xFFE5A97D);
    canvas.drawRect(Rect.fromLTWH(cx - 2, cy + 2, 4, 4), paint);
    
    // Shirt (orange/brown)
    paint.color = const Color(0xFFC05A3E);
    final shirtPath = Path()
      ..moveTo(cx - 6, size.height)
      ..lineTo(cx + 6, size.height)
      ..lineTo(cx + 4, cy + 6)
      ..lineTo(cx - 4, cy + 6)
      ..close();
    canvas.drawPath(shirtPath, paint);
    
    // Face (skin tone)
    paint.color = const Color(0xFFF9CBB0);
    canvas.drawCircle(Offset(cx, cy), 6, paint);
    
    // Hair (black, swooping flat top)
    paint.color = const Color(0xFF111827); // Dark charcoal black
    final hairPath = Path()
      ..moveTo(cx - 6, cy - 2)
      ..quadraticBezierTo(cx - 4, cy - 7, cx + 1, cy - 7)
      ..quadraticBezierTo(cx + 6, cy - 6, cx + 6, cy - 1)
      ..quadraticBezierTo(cx + 2, cy - 4, cx - 1, cy - 3)
      ..quadraticBezierTo(cx - 4, cy - 2, cx - 6, cy - 2)
      ..close();
    canvas.drawPath(hairPath, paint);
    
    // Eyes
    paint.color = const Color(0xFF111827);
    canvas.drawCircle(Offset(cx - 2, cy), 0.8, paint);
    canvas.drawCircle(Offset(cx + 2, cy), 0.8, paint);
    
    // Smile (fine dark smile)
    paint.color = const Color(0xFF4A1515);
    final smilePath = Path()
      ..moveTo(cx - 1.5, cy + 2.5)
      ..quadraticBezierTo(cx, cy + 3.8, cx + 1.5, cy + 2.5)
      ..quadraticBezierTo(cx, cy + 3.0, cx - 1.5, cy + 2.5);
    canvas.drawPath(smilePath, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Painter for dotted line separator
class DottedLinePainter extends CustomPainter {
  final Color color;
  DottedLinePainter({this.color = const Color(0xFFCBD5E1)});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    
    const double dashWidth = 4;
    const double dashSpace = 3;
    double startX = 0;
    
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
