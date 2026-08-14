// One-off generator for the app icon source images, run via:
//   dart run tool/gen_icon.dart
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'png_writer.dart';

const _bg = [0x0E, 0x0F, 0x12, 0xFF];
const _gold = [0xC7, 0x9A, 0x5B, 0xFF];

void main() {
  Directory('assets/icon').createSync(recursive: true);
  writePng('assets/icon/icon.png', _renderMark(size: 1024, markScale: 0.62, paintBackground: true), 1024, 1024);
  writePng(
    'assets/icon/icon_foreground.png',
    _renderMark(size: 1024, markScale: 0.5, paintBackground: false),
    1024,
    1024,
  );
  // Google Play Console's standalone store-listing icon: flat 512x512 PNG.
  writePng(
    'assets/icon/play_store_icon.png',
    _renderMark(size: 512, markScale: 0.62, paintBackground: true),
    512,
    512,
  );
  stdout.writeln('Wrote assets/icon/icon.png, icon_foreground.png, and play_store_icon.png');
}

Uint8List _renderMark({required int size, required double markScale, required bool paintBackground}) {
  final pixels = Uint8List(size * size * 4);
  final cx = size / 2.0;
  final cy = size / 2.0;
  final outerDiameter = size * markScale;
  final outerRadius = outerDiameter / 2;
  final strokeWidth = outerDiameter * 0.16;
  final ringInner = outerRadius - strokeWidth;
  final dotRadius = size * markScale * 0.19;

  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      final dx = x + 0.5 - cx;
      final dy = y + 0.5 - cy;
      final dist = sqrt(dx * dx + dy * dy);
      final isGold = dist <= dotRadius || (dist >= ringInner && dist <= outerRadius);
      final idx = (y * size + x) * 4;
      final color = isGold ? _gold : (paintBackground ? _bg : const [0, 0, 0, 0]);
      pixels[idx] = color[0];
      pixels[idx + 1] = color[1];
      pixels[idx + 2] = color[2];
      pixels[idx + 3] = color[3];
    }
  }
  return pixels;
}
