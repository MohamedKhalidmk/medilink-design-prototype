import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Converts an SVG file to PNG format
///
/// [svgPath] - Path to the input SVG file
/// [pngPath] - Path where the output PNG file should be saved
/// [size] - Size of the output PNG image
Future<void> convertSvgToPng({
  required String svgPath,
  required String pngPath,
  Size size = const Size(48, 48),
}) async {
  try {
    // Load the SVG file
    final String svgString = await File(svgPath).readAsString();

    // Create a widget to render the SVG
    final svgWidget = SvgPicture.string(
      svgString,
      width: size.width,
      height: size.height,
    );

    // Create a render object
    final RenderRepaintBoundary boundary = RenderRepaintBoundary();
    final PipelineOwner pipelineOwner = PipelineOwner();
    final BuildOwner buildOwner = BuildOwner(focusManager: FocusManager());

    boundary.attach(pipelineOwner);

    // Render the widget
    final RenderObjectToWidgetElement<RenderBox> rootElement =
        RenderObjectToWidgetAdapter<RenderBox>(
          container: boundary,
          child: svgWidget,
        ).attachToRenderTree(buildOwner);

    buildOwner.buildScope(rootElement);
    buildOwner.finalizeTree();

    pipelineOwner.flushLayout();
    pipelineOwner.flushCompositingBits();
    pipelineOwner.flushPaint();

    // Convert to image
    final ui.Image image = await boundary.toImage(pixelRatio: 1.0);
    final ByteData? byteData = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );

    if (byteData != null) {
      // Save the PNG file
      final File file = File(pngPath);
      await file.writeAsBytes(byteData.buffer.asUint8List());
    } else {
      throw Exception('Failed to convert image to PNG format');
    }
  } catch (e) {
    throw Exception('Failed to convert SVG to PNG: $e');
  }
}
