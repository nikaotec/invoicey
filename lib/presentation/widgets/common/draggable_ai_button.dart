import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class DraggableAiButton extends StatefulWidget {
  final VoidCallback onTap;
  const DraggableAiButton({super.key, required this.onTap});

  @override
  State<DraggableAiButton> createState() => _DraggableAiButtonState();
}

class _DraggableAiButtonState extends State<DraggableAiButton> {
  Offset _position = Offset.zero;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final size = MediaQuery.of(context).size;
      final padding = MediaQuery.of(context).padding;

      // Default position: bottom right, above tab bar area
      // Extended FAB is roughly 170x56
      setState(() {
        _position = Offset(
          size.width - 170 - 12, // Right margin (tightened from 20/16 to 12)
          size.height -
              padding.bottom -
              56 -
              90, // Above bottom nav (~80) + padding
        );
      });
      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding;
    const double btnWidth = 170;
    const double btnHeight = 56;

    // Ensure position is within valid range even if size changes (e.g. rotation)
    final double left = _position.dx.clamp(12.0, size.width - btnWidth - 12.0);
    final double top = _position.dy.clamp(
      padding.top + 16.0,
      size.height - btnHeight - 20.0,
    );

    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _position = Offset(
              _position.dx + details.delta.dx,
              _position.dy + details.delta.dy,
            );
          });
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: FloatingActionButton.extended(
            onPressed: widget.onTap,
            backgroundColor: const Color(0xFF111827),
            foregroundColor: Colors.white,
            elevation: 4,
            highlightElevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            icon: const Icon(
              Icons.auto_awesome,
              size: 18,
              color: AppColors.primary,
            ),
            label: const Text(
              'Create with AI',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: AppTypography.body,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
