import 'package:flutter/material.dart';

class BotAvatar extends StatelessWidget {
  final double size;
  final Color? backgroundColor;

  const BotAvatar({super.key, this.size = 48, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        shape: BoxShape.circle,
      ),
      child: CustomPaint(painter: BotAvatarPainter()),
    );
  }
}

class BotAvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw center diamond
    paint.color = const Color(0xFF3B82C4);
    final centerPath =
        Path()
          ..moveTo(size.width / 2, size.height * 0.25) // Top
          ..lineTo(size.width * 0.375, size.height * 0.375) // Left
          ..lineTo(size.width / 2, size.height / 2) // Bottom
          ..lineTo(size.width * 0.625, size.height * 0.375) // Right
          ..close();
    canvas.drawPath(centerPath, paint);

    // Draw left diamond
    paint.color = const Color(0xFF64A5E8);
    final leftPath =
        Path()
          ..moveTo(size.width * 0.25, size.height * 0.375) // Top
          ..lineTo(size.width * 0.375, size.height / 2) // Right
          ..lineTo(size.width * 0.25, size.height * 0.625) // Bottom
          ..lineTo(size.width * 0.125, size.height / 2) // Left
          ..close();
    canvas.drawPath(leftPath, paint);

    // Draw right diamond
    final rightPath =
        Path()
          ..moveTo(size.width * 0.75, size.height * 0.375) // Top
          ..lineTo(size.width * 0.875, size.height / 2) // Right
          ..lineTo(size.width * 0.75, size.height * 0.625) // Bottom
          ..lineTo(size.width * 0.625, size.height / 2) // Left
          ..close();
    canvas.drawPath(rightPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
