// Generates the Google Play "Feature graphic" (1024x500), run via:
//   dart run tool/gen_feature_graphic.dart
// Logo mark + a hand-drawn dot-matrix "ZIKR COUNT" wordmark, since no font
// rasterizer is available in this pure-Dart (no Flutter engine) pipeline.
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'png_writer.dart';

const _w = 1024;
const _h = 500;
const _bg = [0x0E, 0x0F, 0x12];
const _gold = [0xC7, 0x9A, 0x5B];

// 5x7 dot-matrix glyphs for the letters needed in "ZIKR COUNT".
const _glyphs = {
  'Z': [
    '11111',
    '00001',
    '00010',
    '00100',
    '01000',
    '10000',
    '11111',
  ],
  'I': [
    '11111',
    '00100',
    '00100',
    '00100',
    '00100',
    '00100',
    '11111',
  ],
  'K': [
    '10001',
    '10010',
    '10100',
    '11000',
    '10100',
    '10010',
    '10001',
  ],
  'R': [
    '11110',
    '10001',
    '10001',
    '11110',
    '10100',
    '10010',
    '10001',
  ],
  'C': [
    '01111',
    '10000',
    '10000',
    '10000',
    '10000',
    '10000',
    '01111',
  ],
  'O': [
    '01110',
    '10001',
    '10001',
    '10001',
    '10001',
    '10001',
    '01110',
  ],
  'U': [
    '10001',
    '10001',
    '10001',
    '10001',
    '10001',
    '10001',
    '01110',
  ],
  'N': [
    '10001',
    '11001',
    '10101',
    '10011',
    '10001',
    '10001',
    '10001',
  ],
  'T': [
    '11111',
    '00100',
    '00100',
    '00100',
    '00100',
    '00100',
    '00100',
  ],
};

void main() {
  Directory('assets/icon').createSync(recursive: true);
  final pixels = _render();
  writePng('assets/icon/feature_graphic.png', pixels, _w, _h);
  stdout.writeln('Wrote assets/icon/feature_graphic.png');
}

Uint8List _render() {
  final pixels = Uint8List(_w * _h * 4);

  // Logo mark geometry (ring + dot), left side, vertically centered.
  const logoCx = 160.0;
  const logoCy = _h / 2.0;
  const outerRadius = 110.0;
  const strokeWidth = outerRadius * 0.32;
  const ringInner = outerRadius - strokeWidth;
  const dotRadius = 220 * 0.19;
  const glowRadius = 280.0;

  // Wordmark geometry: "ZIKR COUNT" as 5x7 blocks, 1-col gaps, 3-col word gap.
  const word = ['Z', 'I', 'K', 'R', ' ', 'C', 'O', 'U', 'N', 'T'];
  const block = 11.0;
  const textStartX = 330.0;
  const textStartY = (_h - 7 * block) / 2.0;

  // Precompute each glyph's column span (x offset, width in cols) for lookup.
  final glyphPositions = <_GlyphPlacement>[];
  var colCursor = 0;
  for (final ch in word) {
    if (ch == ' ') {
      colCursor += 3;
      continue;
    }
    glyphPositions.add(_GlyphPlacement(ch, colCursor));
    colCursor += 6; // 5 cols + 1 gap
  }

  for (var y = 0; y < _h; y++) {
    for (var x = 0; x < _w; x++) {
      final idx = (y * _w + x) * 4;

      // Logo mark.
      final dx = x + 0.5 - logoCx;
      final dy = y + 0.5 - logoCy;
      final dist = sqrt(dx * dx + dy * dy);
      final inLogo = dist <= dotRadius || (dist >= ringInner && dist <= outerRadius);

      // Wordmark.
      var inText = false;
      if (x >= textStartX && y >= textStartY) {
        final col = ((x - textStartX) / block).floor();
        final row = ((y - textStartY) / block).floor();
        if (row >= 0 && row < 7) {
          for (final g in glyphPositions) {
            final localCol = col - g.startCol;
            if (localCol >= 0 && localCol < 5) {
              if (_glyphs[g.char]![row][localCol] == '1') inText = true;
              break;
            }
          }
        }
      }

      if (inLogo || inText) {
        pixels[idx] = _gold[0];
        pixels[idx + 1] = _gold[1];
        pixels[idx + 2] = _gold[2];
        pixels[idx + 3] = 0xFF;
      } else {
        // Soft radial glow behind the logo, blended over the background.
        var r = _bg[0], g = _bg[1], b = _bg[2];
        if (dist < glowRadius) {
          final alpha = 0.15 * pow(1 - dist / glowRadius, 2);
          r = (_bg[0] * (1 - alpha) + _gold[0] * alpha).round();
          g = (_bg[1] * (1 - alpha) + _gold[1] * alpha).round();
          b = (_bg[2] * (1 - alpha) + _gold[2] * alpha).round();
        }
        pixels[idx] = r;
        pixels[idx + 1] = g;
        pixels[idx + 2] = b;
        pixels[idx + 3] = 0xFF;
      }
    }
  }
  return pixels;
}

class _GlyphPlacement {
  const _GlyphPlacement(this.char, this.startCol);
  final String char;
  final int startCol;
}
