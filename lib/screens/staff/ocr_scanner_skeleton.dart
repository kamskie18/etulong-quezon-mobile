import 'package:flutter/material.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';

class OcrScannerSkeleton extends StatefulWidget {
  final LanguageProvider lang;
  final ThemeProvider theme;

  const OcrScannerSkeleton({
    super.key,
    required this.lang,
    required this.theme,
  });

  @override
  State<OcrScannerSkeleton> createState() => _OcrScannerSkeletonState();
}

class _OcrScannerSkeletonState extends State<OcrScannerSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scanAnimation;
  bool _isSimulatingScan = true;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scanAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_animController);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OCR Scanner (Phase 2 Skeleton)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Scope & Limitation Alert Box (Matching User Prompt & Paper)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF59E0B)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info_outline, color: Color(0xFFB45309), size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Scope & Limitations: Skeleton Preview Only',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB45309),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'As established in the research scope (Chapters 1 & 3), automatic batch scanning by constituents is not active at this phase. This screen provides the visual skeleton and interface architecture for future OCR integration.',
                          style: TextStyle(fontSize: 11, color: Color(0xFF78350F), height: 1.35),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Viewfinder Camera Scanner Frame Skeleton
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    height: 280,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF0D5C75), width: 2),
                    ),
                    child: Stack(
                      children: [
                        // Corner brackets
                        Positioned(
                          top: 16,
                          left: 16,
                          child: _buildCorner(isTop: true, isLeft: true),
                        ),
                        Positioned(
                          top: 16,
                          right: 16,
                          child: _buildCorner(isTop: true, isLeft: false),
                        ),
                        Positioned(
                          bottom: 16,
                          left: 16,
                          child: _buildCorner(isTop: false, isLeft: true),
                        ),
                        Positioned(
                          bottom: 16,
                          right: 16,
                          child: _buildCorner(isTop: false, isLeft: false),
                        ),

                        // Document Guide Graphic
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.document_scanner,
                                size: 54,
                                color: Colors.white.withOpacity(0.35),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Align Barangay Document Inside Frame',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '[Slot: Certificate of Indigency]',
                                style: TextStyle(
                                  color: const Color(0xFF148899).withOpacity(0.9),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Animated Scanning Laser Bar
                        if (_isSimulatingScan)
                          AnimatedBuilder(
                            animation: _scanAnimation,
                            builder: (context, child) {
                              return Positioned(
                                top: 20 + (_scanAnimation.value * 230),
                                left: 24,
                                right: 24,
                                child: Container(
                                  height: 3,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        Color(0xFF22C55E),
                                        Colors.transparent,
                                      ],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.green.withOpacity(0.6),
                                        blurRadius: 10,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Simulated OCR Extraction Properties Skeleton
            Text(
              'OCR Pipeline Status (Phase 2 Pipeline):',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildPipelineItem('Image Preprocessing & Deskewing', 'Ready (Tesseract v5.0)', true),
            _buildPipelineItem('Document-Type Classification Slot', 'Certificate of Indigency', true),
            _buildPipelineItem('Text Extraction (Cebuano/English)', 'Simulated 94% confidence', true),
            _buildPipelineItem('Mandatory Staff Confirmation Flag', 'Enforced by System', true),
            const SizedBox(height: 24),

            // Control Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _isSimulatingScan = !_isSimulatingScan;
                      });
                    },
                    child: Text(_isSimulatingScan ? 'Pause Laser' : 'Resume Laser'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Back to Review'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCorner({required bool isTop, required bool isLeft}) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        border: Border(
          top: isTop
              ? const BorderSide(color: Color(0xFF22C55E), width: 3)
              : BorderSide.none,
          bottom: !isTop
              ? const BorderSide(color: Color(0xFF22C55E), width: 3)
              : BorderSide.none,
          left: isLeft
              ? const BorderSide(color: Color(0xFF22C55E), width: 3)
              : BorderSide.none,
          right: !isLeft
              ? const BorderSide(color: Color(0xFF22C55E), width: 3)
              : BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPipelineItem(String title, String value, bool active) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                active ? Icons.check_circle : Icons.radio_button_unchecked,
                size: 16,
                color: active ? Colors.green : Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D5C75),
            ),
          ),
        ],
      ),
    );
  }
}
