import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/dashboard_controller.dart';

class SelectStopScreen extends StatefulWidget {
  final bool focusToField;
  const SelectStopScreen({super.key, this.focusToField = false});

  @override
  State<SelectStopScreen> createState() => _SelectStopScreenState();
}

class _SelectStopScreenState extends State<SelectStopScreen> {
  final DashboardController controller = Get.find<DashboardController>();
  
  late final TextEditingController _fromController;
  late final TextEditingController _toController;
  
  late final FocusNode _fromFocusNode;
  late final FocusNode _toFocusNode;

  bool _isFromFocused = true;

  // Master list of Surat stops/areas
  final List<String> _suratStops = [
    'Umra Naka',
    'Umra Gaam Brts',
    'Umra Health Centre',
    'Umra Food Park',
    'Umabhavan',
    'Utran Power House',
    'Utran Lake Garden',
    'Utran Railway Station',
    'Community Hall Utran',
    'Utran R.O.B. Bridge Brts',
    'Railway Station',
    'S.V.N.I.T.',
    'Umra Gaam',
    'Pal R.T.O.',
    'Adajan Patia',
    'Adajan Gam',
    'Piplod',
    'Vesu VIP Road',
    'Chowk Bazar',
    'Varachha BRTS',
    'Katargam Darwaja',
    'Sahara Darwaja',
    'Athwa Gate',
  ];

  // Popular list shown when query is empty
  final List<String> _popularStops = [
    'Railway Station',
    'S.V.N.I.T.',
    'Umra Gaam',
    'Pal R.T.O.',
    'Adajan Patia',
    'Vesu VIP Road',
  ];

  List<String> _filteredStops = [];

  bool get _isQueryEmpty {
    return _isFromFocused
        ? _fromController.text.isEmpty
        : _toController.text.isEmpty;
  }

  @override
  void initState() {
    super.initState();
    
    _fromController = TextEditingController(text: controller.fromStop.value);
    _toController = TextEditingController(text: controller.toStop.value);
    
    _fromFocusNode = FocusNode();
    _toFocusNode = FocusNode();

    _isFromFocused = !widget.focusToField;

    // Listen to focus changes
    _fromFocusNode.addListener(() {
      if (_fromFocusNode.hasFocus) {
        setState(() {
          _isFromFocused = true;
        });
        _filterStops(_fromController.text);
      }
    });

    _toFocusNode.addListener(() {
      if (_toFocusNode.hasFocus) {
        setState(() {
          _isFromFocused = false;
        });
        _filterStops(_toController.text);
      }
    });

    // Initial focus request
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.focusToField) {
        _toFocusNode.requestFocus();
      } else {
        _fromFocusNode.requestFocus();
      }
    });

    // Populate initial filtered list
    _filterStops(widget.focusToField ? _toController.text : _fromController.text);
  }

  void _filterStops(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredStops = List.from(_popularStops);
      });
    } else {
      setState(() {
        _filteredStops = _suratStops
            .where((stop) => stop.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    }
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _fromFocusNode.dispose();
    _toFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 24),
          onPressed: () => Get.back(),
        ),
        titleSpacing: 0,
        title: Text(
          'Select a stop - Surat',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: () {},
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Input Fields Container ───────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildSearchInputField(
                    label: 'From',
                    controller: _fromController,
                    focusNode: _fromFocusNode,
                    isActive: _isFromFocused,
                    onChanged: _filterStops,
                    onClear: () {
                      _fromController.clear();
                      controller.clearFromStop();
                      _filterStops('');
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildSearchInputField(
                    label: 'To',
                    controller: _toController,
                    focusNode: _toFocusNode,
                    isActive: !_isFromFocused,
                    onChanged: _filterStops,
                    onClear: () {
                      _toController.clear();
                      controller.clearToStop();
                      _filterStops('');
                    },
                  ),
                ],
              ),
            ),
            
            // Divider
            Container(height: 1, color: const Color(0xFFEEEEEE)),

            // ── Suggested Stops Section Header ────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                _isQueryEmpty ? 'Popular Stops' : 'Suggested Stops',
                style: GoogleFonts.inter(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.1,
                ),
              ),
            ),

            // ── Filtered Stops List ───────────────────────────────────
            Expanded(
              child: _filteredStops.isEmpty
                  ? Center(
                      child: Text(
                        'No stops found',
                        style: GoogleFonts.inter(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    )
                  : ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: _filteredStops.length,
                      separatorBuilder: (context, index) => const Divider(
                        height: 1,
                        color: Color(0xFFF3F4F6),
                        indent: 16,
                        endIndent: 16,
                      ),
                      itemBuilder: (context, index) {
                        final stop = _filteredStops[index];
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
                          title: Text(
                            stop,
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onTap: () {
                            if (_isFromFocused) {
                              // Set From stop
                              controller.selectFromStop(stop);
                              _fromController.text = stop;
                              // Switch focus to To stop
                              _toFocusNode.requestFocus();
                            } else {
                              // Set To stop
                              controller.selectToStop(stop);
                              _toController.text = stop;
                              // If both are ready, pop
                              if (controller.fromStop.value.isNotEmpty) {
                                Get.back();
                              } else {
                                // If From is empty, switch to From
                                _fromFocusNode.requestFocus();
                              }
                            }
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchInputField({
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    required bool isActive,
    required ValueChanged<String> onChanged,
    required VoidCallback onClear,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isActive ? const Color(0xFF00B9F5) : const Color(0xFFD1D5DB),
              width: isActive ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  onChanged: onChanged,
                  style: GoogleFonts.inter(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12.0),
                    hintText: label,
                    hintStyle: GoogleFonts.inter(
                      color: const Color(0xFF9CA3AF),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              if (controller.text.isNotEmpty)
                IconButton(
                  icon: const Icon(
                    Icons.cancel_rounded,
                    color: Color(0xFF9CA3AF),
                    size: 18,
                  ),
                  onPressed: onClear,
                ),
            ],
          ),
        ),
        if (isActive || controller.text.isNotEmpty)
          Positioned(
            left: 10,
            top: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              color: Colors.white,
              child: Text(
                label,
                style: GoogleFonts.inter(
                  color: isActive ? const Color(0xFF00B9F5) : const Color(0xFF9CA3AF),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
