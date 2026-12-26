import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/city.dart';
import '../../domain/models/landing.dart';
import '../../domain/models/project_filters.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';
import '../../presentation/pages/account/account_screen.dart';
import '../../presentation/pages/building/building_screen.dart';
import '../../presentation/pages/compare/compare_screen.dart';
import '../../presentation/pages/home/home_screen.dart';
import '../../presentation/pages/projects/project_details_screen.dart';
import '../../presentation/pages/projects/projects_screen.dart';
import '../../presentation/pages/property/property_details_screen.dart';
import '../../presentation/pages/search/search_screen.dart';
import '../../presentation/pages/site_page/site_page_screen.dart';
import '../../presentation/view_models/compare_view_model.dart';
import '../../presentation/widgets/page_not_found.dart';

abstract final class AppRouter {
  static final GoRouter router = create();

  static GoRouter create({String initialLocation = RoutePath.initial}) => GoRouter(
    initialLocation: initialLocation,
    errorBuilder: (context, state) => const PageNotFound(),
    routes: [
      GoRoute(
        path: RoutePath.initial,
        name: RouteName.home,
        pageBuilder: (context, state) {
          final cityId = _cityOf(state);
          // Another city starts at the top of its page, with a search of its own.
          return NoTransitionPage(
            key: ValueKey('home-$cityId'),
            child: HomeScreen(cityId: cityId),
          );
        },
      ),
      GoRoute(
        path: RoutePath.rent,
        name: RouteName.rent,
        pageBuilder: (context, state) => _searchPage(state, Deal.rent),
        routes: _landings(Deal.rent),
      ),
      GoRoute(
        path: RoutePath.buy,
        name: RouteName.buy,
        pageBuilder: (context, state) => _searchPage(state, Deal.sale),
        routes: _landings(Deal.sale),
      ),
      GoRoute(
        path: RoutePath.search,
        name: RouteName.search,
        // Links from before there was one page for each deal.
        redirect: (context, state) =>
            state.uri.queryParameters['status'] == 'For Sale' ? RoutePath.buy : RoutePath.rent,
      ),
      GoRoute(
        path: RoutePath.propertyDetail,
        name: RouteName.propertyDetail,
        pageBuilder: (context, state) {
          final slug = state.pathParameters['id']!;
          return NoTransitionPage(
            key: ValueKey('property-$slug'),
            child: PropertyDetailsScreen(slug: slug),
          );
        },
      ),
      GoRoute(
        path: RoutePath.projects,
        name: RouteName.projects,
        pageBuilder: (context, state) => NoTransitionPage(
          child: ProjectsScreen(
            filters: ProjectFilters.fromQuery(_cityOf(state), state.uri.queryParameters),
          ),
        ),
      ),
      GoRoute(
        path: RoutePath.projectDetail,
        name: RouteName.projectDetail,
        pageBuilder: (context, state) {
          final slug = state.pathParameters['slug']!;
          return NoTransitionPage(
            key: ValueKey('project-$slug'),
            child: ProjectDetailsScreen(slug: slug),
          );
        },
      ),
      GoRoute(
        path: RoutePath.buildingDetail,
        name: RouteName.buildingDetail,
        pageBuilder: (context, state) {
          final id = state.pathParameters['id']!;
          return NoTransitionPage(
            key: ValueKey('building-$id'),
            child: BuildingScreen(
              buildingId: id,
              askedFloor: int.tryParse(state.uri.queryParameters['floor'] ?? ''),
            ),
          );
        },
      ),
      GoRoute(
        path: RoutePath.compare,
        name: RouteName.compare,
        pageBuilder: (context, state) => NoTransitionPage(
          child: CompareScreen(slugs: readComparedSlugs(state.uri.queryParameters['homes'])),
        ),
      ),
      GoRoute(
        path: RoutePath.account,
        name: RouteName.account,
        pageBuilder: (context, state) => NoTransitionPage(
          child: AccountScreen(next: RoutePath.safeReturn(state.uri.queryParameters['next'])),
        ),
      ),
      // Saved homes had a page of their own before there were accounts.
      GoRoute(path: RoutePath.saved, redirect: (context, state) => RoutePath.account),
      GoRoute(
        path: RoutePath.sitePage,
        name: RouteName.sitePage,
        pageBuilder: (context, state) {
          final id = state.pathParameters['id']!;
          return NoTransitionPage(
            key: ValueKey('page-$id'),
            child: SitePageScreen(pageId: id),
          );
        },
      ),
    ],
  );

  /// Rent and Buy share a key, so an open filter and the place on the page survive a change.
  static Page<void> _searchPage(GoRouterState state, Deal deal) => NoTransitionPage(
    key: const ValueKey('search'),
    child: SearchScreen(filters: PropertyFilters.fromQuery(deal, state.uri.queryParameters)),
  );

  /// The searches with an address in words, such as `/rent/bangkok/ari/2-bedrooms`.
  static List<RouteBase> _landings(Deal deal) => [
    for (final path in [':city', ':city/:place', ':city/:place/:choice'])
      GoRoute(
        path: path,
        pageBuilder: (context, state) {
          final filters = readLanding(deal, state.uri.pathSegments.skip(1).toList());
          return NoTransitionPage(
            key: const ValueKey('search'),
            child: filters == null
                ? const PageNotFound()
                : SearchScreen(filters: filters, isLanding: true),
          );
        },
      ),
  ];

  static String _cityOf(GoRouterState state) =>
      PropertyFilters.fromQuery(Deal.rent, state.uri.queryParameters).cityId;
}

abstract final class RoutePath {
  static const String initial = '/';
  static const String buy = '/buy';
  static const String rent = '/rent';
  static const String search = '/search';
  static const String saved = '/saved';
  static const String projects = '/projects';
  static const String projectDetail = '/projects/:slug';
  static const String propertyDetail = '/property/:id';
  static const String buildingDetail = '/buildings/:id';
  static const String compare = '/compare';
  static const String account = '/account';
  static const String sitePage = '/pages/:id';

  static String property(String slug) => '/property/$slug';
  static String project(String slug) => '/projects/$slug';
  static String page(String id) => '/pages/$id';

  static String building(String id, {int? floor}) =>
      withQuery('/buildings/$id', {if (floor != null) 'floor': '$floor'});

  static String comparison(Iterable<String> slugs) =>
      slugs.isEmpty ? compare : '$compare?homes=${slugs.join(',')}';

  /// Signing in leads back to [next].
  static String accountThen(String next) => withQuery(account, {'next': next});

  static String home(String cityId) =>
      withQuery(initial, {if (cityId != City.firstId) 'city': cityId});

  static String searchFor(PropertyFilters filters) =>
      withQuery(_searchPath(filters.deal), filters.toQuery());

  /// The address in words. Only for the filters that such an address can hold.
  static String landing(PropertyFilters filters) =>
      [_searchPath(filters.deal), ...landingSegments(filters)].join('/');

  static String projectsFor(ProjectFilters filters) => withQuery(projects, filters.toQuery());

  static String withQuery(String path, Map<String, String> query) =>
      Uri(path: path, queryParameters: query.isEmpty ? null : query).toString();

  static final RegExp _ownAddress = RegExp(r'^/(?![/\\])[\w\-/?=&,.%+]*$');

  /// Anyone can write an address, so one that would lead away from this site is ignored.
  static String safeReturn(String? address) =>
      address != null && _ownAddress.hasMatch(address) ? address : account;

  static String _searchPath(Deal deal) => deal == Deal.rent ? rent : buy;
}

abstract final class RouteName {
  static const String home = 'home';
  static const String buy = 'buy';
  static const String rent = 'rent';
  static const String search = 'search';
  static const String projects = 'projects';
  static const String projectDetail = 'projectDetail';
  static const String propertyDetail = 'propertyDetail';
  static const String buildingDetail = 'buildingDetail';
  static const String compare = 'compare';
  static const String account = 'account';
  static const String sitePage = 'sitePage';
}
