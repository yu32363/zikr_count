import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:gal/gal.dart';

/// Captures a widget (via a [RepaintBoundary]'s [GlobalKey]) as a PNG and
/// saves it to the device photo gallery.
class GalleryService {
  GalleryService._();

  static Future<bool> saveWidgetAsImage(GlobalKey boundaryKey) async {
    final boundary = boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return false;

    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) return false;
    final bytes = byteData.buffer.asUint8List();

    final hasAccess = await Gal.requestAccess();
    if (!hasAccess) return false;

    await Gal.putImageBytes(Uint8List.fromList(bytes), name: 'zikr_summary_${DateTime.now().millisecondsSinceEpoch}');
    return true;
  }
}
