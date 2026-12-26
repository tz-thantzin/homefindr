import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../domain/models/property.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/property_photo_view.dart';

/// The first photos of a home side by side. A press opens all of them.
class PhotoMosaic extends StatelessWidget {
  const PhotoMosaic({super.key, required this.photos});

  static const double _height = 480;
  static const double _phoneHeight = 388;

  final List<PropertyPhoto> photos;

  void _open(BuildContext context, int index) => showDialog<void>(
    context: context,
    useSafeArea: false,
    builder: (_) => _PhotoViewer(photos: photos, start: index),
  );

  @override
  Widget build(BuildContext context) {
    final isPhone = context.isMobile;
    final shown = photos.take(isPhone ? 1 : 3).toList();

    Widget photo(int index) => Pressable(
      onTap: () => _open(context, index),
      focusRadius: 0,
      builder: (context, _) =>
          PropertyPhotoView(photos[index], alt: photos[index].altIn(context.languageCode)),
    );

    final frame = SizedBox(
      height: isPhone ? _phoneHeight : _height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (shown.isEmpty)
            const PropertyPhotoView(null)
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: s8,
              children: [
                Expanded(flex: 2, child: photo(0)),
                if (shown.length > 1)
                  Expanded(
                    child: Column(
                      spacing: s8,
                      children: [
                        for (var index = 1; index < shown.length; index++)
                          Expanded(child: photo(index)),
                      ],
                    ),
                  ),
              ],
            ),
          if (photos.isNotEmpty)
            Positioned(
              right: s16,
              bottom: s16,
              child: Pressable(
                onTap: () => _open(context, 0),
                builder: (context, isHovered) => Container(
                  height: kTouchTarget,
                  padding: const EdgeInsets.symmetric(horizontal: s16),
                  decoration: BoxDecoration(
                    color: isHovered ? kLinen : kPaper,
                    borderRadius: BorderRadius.circular(kRadiusControl),
                  ),
                  child: Align(
                    widthFactor: 1,
                    child: Text(
                      context.localization.all_photos(photos.length),
                      style: context.strongText,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    if (isPhone) return frame;
    return Gutter(
      child: ClipRRect(borderRadius: BorderRadius.circular(kRadiusSheet), child: frame),
    );
  }
}

/// One photo at a time on navy, moved by button, key or swipe.
class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.photos, required this.start});

  final List<PropertyPhoto> photos;
  final int start;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late int _index = widget.start;

  void _move(int steps) => setState(() => _index = (_index + steps) % widget.photos.length);

  void _swipe(DragEndDetails details) {
    final speed = details.primaryVelocity ?? 0;
    if (speed != 0) _move(speed < 0 ? 1 : -1);
  }

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final photos = widget.photos;
    final photo = photos[_index];
    final hasMore = photos.length > 1;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _move(-1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _move(1),
      },
      child: Focus(
        autofocus: true,
        child: Material(
          color: kNavy,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(s12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          words.photo_of(_index + 1, photos.length),
                          style: context.bodyText.onNavy.tabular,
                        ),
                      ),
                      _RoundButton(
                        icon: Icons.close,
                        label: words.close_photos,
                        onTap: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onHorizontalDragEnd: hasMore ? _swipe : null,
                    child: PropertyPhotoView(
                      photo,
                      key: ValueKey(photo.path),
                      fit: BoxFit.contain,
                      alt: photo.altIn(context.languageCode),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(s16),
                  child: Column(
                    spacing: s12,
                    children: [
                      Text(
                        photo.altIn(context.languageCode),
                        textAlign: TextAlign.center,
                        style: context.bodyText.mutedOnNavy,
                      ),
                      if (hasMore)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: s16,
                          children: [
                            _RoundButton(
                              icon: Icons.arrow_back,
                              label: words.previous_photo,
                              onTap: () => _move(-1),
                            ),
                            _RoundButton(
                              icon: Icons.arrow_forward,
                              label: words.next_photo,
                              onTap: () => _move(1),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      label: label,
      focusRadius: kTouchTarget,
      builder: (context, isHovered) => Container(
        width: s48,
        height: s48,
        decoration: BoxDecoration(
          color: isHovered ? kNavyRule : kNavyRaised,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: kAlabaster),
      ),
    );
  }
}
