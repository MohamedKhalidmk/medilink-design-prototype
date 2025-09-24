import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:medilink/utils/generate_bot_avatar.dart';

Future<void> generateBotImages() async {
  // Generate bot avatar
  final RenderRepaintBoundary boundary = RenderRepaintBoundary();
  final PipelineOwner pipelineOwner = PipelineOwner();
  final BuildOwner buildOwner = BuildOwner(focusManager: FocusManager());

  boundary.attach(pipelineOwner);

  final widget = Container(
    width: 48,
    height: 48,
    decoration: const BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
    ),
    child: CustomPaint(painter: BotAvatarPainter()),
  );

  final element = RenderObjectToWidgetAdapter<RenderBox>(
    container: boundary,
    child: widget,
  ).attachToRenderTree(buildOwner);

  buildOwner.buildScope(element);
  buildOwner.finalizeTree();

  pipelineOwner.flushLayout();
  pipelineOwner.flushCompositingBits();
  pipelineOwner.flushPaint();

  final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
  final ByteData? byteData = await image.toByteData(
    format: ui.ImageByteFormat.png,
  );

  if (byteData != null) {
    final File file = File('assets/images/bot_avatar.png');
    await file.writeAsBytes(byteData.buffer.asUint8List());
  }

  // Generate bot sparkle
  final sparkleWidget = Container(
    width: 48,
    height: 48,
    decoration: const BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
    ),
    child: Stack(
      children: [
        CustomPaint(painter: BotAvatarPainter()),
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF5DCFB6), width: 2),
          ),
        ),
        Positioned(
          top: -4,
          right: -4,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: Color(0xFF5DCFB6),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.star, color: Colors.white, size: 12),
          ),
        ),
      ],
    ),
  );

  final sparkleElement = RenderObjectToWidgetAdapter<RenderBox>(
    container: boundary,
    child: sparkleWidget,
  ).attachToRenderTree(buildOwner);

  buildOwner.buildScope(sparkleElement);
  buildOwner.finalizeTree();

  pipelineOwner.flushLayout();
  pipelineOwner.flushCompositingBits();
  pipelineOwner.flushPaint();

  final ui.Image sparkleImage = await boundary.toImage(pixelRatio: 3.0);
  final ByteData? sparkleByteData = await sparkleImage.toByteData(
    format: ui.ImageByteFormat.png,
  );

  if (sparkleByteData != null) {
    final File file = File('assets/images/bot_sparkle.png');
    await file.writeAsBytes(sparkleByteData.buffer.asUint8List());
  }
}
