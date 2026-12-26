import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/utils/photo_url.dart';
import '../../../domain/models/property.dart';

/// A photo that fills its frame. Its own colour shows until it arrives, and words take its
/// place where there is none.
class PropertyPhotoView extends StatelessWidget {
  const PropertyPhotoView(this.photo, {super.key, this.fit = BoxFit.cover, this.alt = ''});

  final PropertyPhoto? photo;
  final BoxFit fit;

  /// Empty where the words beside the photo already say it.
  final String alt;

  @override
  Widget build(BuildContext context) {
    final photo = this.photo;
    if (photo == null) return const _NoPhoto();
    final ground = fit == BoxFit.cover ? colorFromHex(photo.placeholderColour) : kTransparent;
    return ColoredBox(
      color: ground,
      child: PathPhotoView(photo.path, fit: fit, alt: alt),
    );
  }
}

/// The same where only the path of the photo is known.
class PathPhotoView extends StatelessWidget {
  const PathPhotoView(this.path, {super.key, this.fit = BoxFit.cover, this.alt = ''});

  final String? path;
  final BoxFit fit;
  final String alt;

  @override
  Widget build(BuildContext context) {
    final path = this.path;
    if (path == null) return const _NoPhoto();
    return Semantics(
      image: true,
      label: alt.isEmpty ? null : alt,
      excludeSemantics: true,
      child: SizedBox.expand(child: _image(photoUrl(path))),
    );
  }

  Widget _image(String url) {
    if (kIsWeb) {
      return Image.network(
        url,
        fit: fit,
        // The photos carry no CORS header, so the canvas may not read them. An <img> element may.
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        errorBuilder: (_, _, _) => const _NoPhoto(),
      );
    }
    return CachedNetworkImage(imageUrl: url, fit: fit, errorWidget: (_, _, _) => const _NoPhoto());
  }
}

class _NoPhoto extends StatelessWidget {
  const _NoPhoto();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: kLinen,
      child: Center(child: Text(context.localization.no_photo, style: context.smallText.muted)),
    );
  }
}
