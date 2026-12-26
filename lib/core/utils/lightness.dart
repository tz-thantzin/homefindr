import 'dart:math' as math;
import 'dart:ui';

/// The same hue with at least this much light, as `oklch(from … max(l, least) c h)` does in CSS.
///
/// The signs of some train lines are too dark for navy.
Color withLeastLightness(Color color, double least) {
  final (:lightness, :a, :b) = _toOklab(color);
  return lightness >= least ? color : _fromOklab(least, a, b, color.a);
}

double _toLinear(double channel) =>
    channel <= 0.04045 ? channel / 12.92 : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();

double _toGamma(double channel) {
  final value = channel <= 0.0031308
      ? channel * 12.92
      : 1.055 * math.pow(channel, 1 / 2.4).toDouble() - 0.055;
  return value.clamp(0.0, 1.0);
}

double _cubeRoot(double value) => math.pow(value, 1 / 3).toDouble();

// The matrices are those of the Oklab colour space, https://bottosson.github.io/posts/oklab/.

({double lightness, double a, double b}) _toOklab(Color color) {
  final (red, green, blue) = (_toLinear(color.r), _toLinear(color.g), _toLinear(color.b));
  final l = _cubeRoot(0.4122214708 * red + 0.5363325363 * green + 0.0514459929 * blue);
  final m = _cubeRoot(0.2119034982 * red + 0.6806995451 * green + 0.1073969566 * blue);
  final s = _cubeRoot(0.0883024619 * red + 0.2817188376 * green + 0.6299787005 * blue);
  return (
    lightness: 0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
    a: 1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
    b: 0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s,
  );
}

Color _fromOklab(double lightness, double a, double b, double alpha) {
  double cube(double value) => value * value * value;
  final l = cube(lightness + 0.3963377774 * a + 0.2158037573 * b);
  final m = cube(lightness - 0.1055613458 * a - 0.0638541728 * b);
  final s = cube(lightness - 0.0894841775 * a - 1.2914855480 * b);
  return Color.from(
    alpha: alpha,
    red: _toGamma(math.max(4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s, 0)),
    green: _toGamma(math.max(-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s, 0)),
    blue: _toGamma(math.max(-0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s, 0)),
  );
}
