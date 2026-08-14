// Minimal hand-rolled PNG encoder (IHDR/IDAT/IEND, zlib via dart:io) shared
// by the icon/feature-graphic generator scripts. No Flutter engine/GPU
// involved — safe to run in headless environments.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

void writePng(String path, Uint8List rgba, int width, int height) {
  final raw = BytesBuilder();
  for (var y = 0; y < height; y++) {
    raw.addByte(0); // filter type: None
    raw.add(rgba.sublist(y * width * 4, (y + 1) * width * 4));
  }
  final compressed = ZLibEncoder().convert(raw.toBytes());

  final ihdr = ByteData(13)
    ..setUint32(0, width)
    ..setUint32(4, height)
    ..setUint8(8, 8) // bit depth
    ..setUint8(9, 6) // color type: RGBA
    ..setUint8(10, 0)
    ..setUint8(11, 0)
    ..setUint8(12, 0);

  final png = BytesBuilder();
  png.add(const [137, 80, 78, 71, 13, 10, 26, 10]);
  png.add(_chunk('IHDR', ihdr.buffer.asUint8List()));
  png.add(_chunk('IDAT', compressed));
  png.add(_chunk('IEND', Uint8List(0)));

  File(path).writeAsBytesSync(png.toBytes());
}

Uint8List _chunk(String type, List<int> data) {
  final typeBytes = ascii.encode(type);
  final crc = _crc32([...typeBytes, ...data]);
  final out = BytesBuilder();
  out.add((ByteData(4)..setUint32(0, data.length)).buffer.asUint8List());
  out.add(typeBytes);
  out.add(data);
  out.add((ByteData(4)..setUint32(0, crc)).buffer.asUint8List());
  return out.toBytes();
}

final _crcTable = List<int>.generate(256, (n) {
  var c = n;
  for (var k = 0; k < 8; k++) {
    c = (c & 1 != 0) ? (0xEDB88320 ^ (c >> 1)) : (c >> 1);
  }
  return c;
});

int crc32(List<int> bytes) {
  var c = 0xFFFFFFFF;
  for (final b in bytes) {
    c = _crcTable[(c ^ b) & 0xFF] ^ (c >> 8);
  }
  return c ^ 0xFFFFFFFF;
}

int _crc32(List<int> bytes) => crc32(bytes);
