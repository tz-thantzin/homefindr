import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/constant_images.dart';
import '../../core/constants/constant_sizes.dart';
import '../../core/extensions/context_ex.dart';
import '../../core/router/app_router.dart';
import 'common/app_button.dart';
import 'common/page_parts.dart';
import 'layout/site_scaffold.dart';

class PageNotFound extends StatelessWidget {
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final notice = Notice(
      title: words.not_found_title,
      advice: words.not_found_advice,
      actions: [
        AppButton(label: words.not_found_home, onPressed: () => context.go(RoutePath.initial)),
      ],
    );
    final picture = Image.asset(kPageNotFound, height: 280, excludeFromSemantics: true);

    return SiteScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: Gutter(
            vertical: s40,
            child: context.isMobile
                ? Column(children: [picture, notice])
                : Row(
                    spacing: s40,
                    children: [
                      Expanded(child: notice),
                      picture,
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
