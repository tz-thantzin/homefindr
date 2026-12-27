import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/utils/photo_url.dart';
import '../../../domain/models/property.dart';

/// Listing photo that fills its frame. Shows the photo's placeholder color while loading.
class PropertyPhotoView extends StatelessWidget {
  const PropertyPhotoView(this.photo, {super.key, this.fit = BoxFit.cover, this.alt = ''});

  final PropertyPhoto? photo;
  final BoxFit fit;

  /// Leave empty if the surrounding text already describes the photo.
  final String alt;

  @override
  Widget build(BuildContext context) {
    final photo = this.photo;
    if (photo == null) return const _PhotoPlaceholder();
    final ground = fit == BoxFit.cover ? colorFromHex(photo.placeholderColour) : kTransparent;
    return ColoredBox(
      color: ground,
      child: PathPhotoView(photo.path, fit: fit, alt: alt),
    );
  }
}

/// Like [PropertyPhotoView], for when only the path is known.
class PathPhotoView extends StatelessWidget {
  const PathPhotoView(this.path, {super.key, this.fit = BoxFit.cover, this.alt = ''});

  final String? path;
  final BoxFit fit;
  final String alt;

  @override
  Widget build(BuildContext context) {
    final path = this.path;
    if (path == null) return const _PhotoPlaceholder();
    return Semantics(
      image: true,
      label: alt.isEmpty ? null : alt,
      excludeSemantics: true,
      child: SizedBox.expand(
        child: _PhotoImage(url: photoUrl(path), fit: fit),
      ),
    );
  }
}

class _PhotoImage extends StatelessWidget {
  const _PhotoImage({required this.url, required this.fit});

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Image.network(
        url,
        fit: fit,
        // The photo host sends no CORS headers, so the image can't be drawn to canvas. Use an
        // `<img>` element.
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        errorBuilder: (_, _, _) => const _PhotoPlaceholder(),
      );
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      errorWidget: (_, _, _) => const _PhotoPlaceholder(),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: kLinen,
      child: Center(child: Text(context.localization.no_photo, style: context.smallText.muted)),
    );
  }
}
