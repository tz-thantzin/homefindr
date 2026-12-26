import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../domain/models/property.dart';
import '../common/pressable.dart';
import '../common/property_photo_view.dart';

/// The photos of a card, one at a time. Only the first loads until someone asks for the next.
class PhotoStrip extends StatefulWidget {
  const PhotoStrip({super.key, required this.photos, required this.onTap});

  final List<PropertyPhoto> photos;
  final VoidCallback onTap;

  @override
  State<PhotoStrip> createState() => _PhotoStripState();
}

class _PhotoStripState extends State<PhotoStrip> {
  int _index = 0;
  bool _isHovered = false;

  void _move(int steps) => setState(() => _index = (_index + steps) % widget.photos.length);

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    final photo = photos.isEmpty ? null : photos[_index];
    final hasMore = photos.length > 1;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: PropertyPhotoView(
              photo,
              key: ValueKey(photo?.path),
              alt: photo?.altIn(context.languageCode) ?? '',
            ),
          ),
          if (hasMore && _isHovered) ...[
            Align(
              alignment: Alignment.centerLeft,
              child: _Arrow(
                icon: Icons.chevron_left,
                label: context.localization.previous_photo,
                onTap: () => _move(-1),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: _Arrow(
                icon: Icons.chevron_right,
                label: context.localization.next_photo,
                onTap: () => _move(1),
              ),
            ),
          ],
          if (hasMore)
            Positioned(
              right: s10,
              bottom: s10,
              // A phone has no resting mouse, so there the count is the button.
              child: Pressable(
                onTap: () => _move(1),
                label: context.localization.next_photo,
                focusRadius: kRadiusPhoto,
                builder: (context, _) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: s8, vertical: s2),
                  decoration: BoxDecoration(
                    color: kNavy,
                    borderRadius: BorderRadius.circular(kRadiusPhoto),
                  ),
                  child: Text(
                    '${_index + 1}/${photos.length}',
                    style: context.smallText.onNavy.tabular,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: s8),
      child: Pressable(
        onTap: onTap,
        label: label,
        focusRadius: kTouchTarget,
        builder: (context, isHovered) => Container(
          width: s36,
          height: s36,
          decoration: BoxDecoration(color: isHovered ? kLinen : kPaper, shape: BoxShape.circle),
          child: Icon(icon, size: s22, color: kNavy),
        ),
      ),
    );
  }
}
