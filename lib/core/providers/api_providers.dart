import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/place_repository_impl.dart';
import '../../data/repositories/project_repository_impl.dart';
import '../../data/repositories/property_repository_impl.dart';
import '../../data/repositories/site_repository_impl.dart';
import '../../data/repositories/visitor_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/place_repository.dart';
import '../../domain/repositories/project_repository.dart';
import '../../domain/repositories/property_repository.dart';
import '../../domain/repositories/site_repository.dart';
import '../../domain/repositories/visitor_repository.dart';
import '../network/api_client.dart';
import '../network/supabase_api.dart';
import 'session_provider.dart';

/// Tests replace this one to answer without a network.
final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(client: ref.watch(httpClientProvider)),
);

/// Asks as a stranger, which is all that a public page needs.
final supabaseApiProvider = Provider<SupabaseApi>(
  (ref) => SupabaseApi(ref.watch(apiClientProvider)),
);

/// Asks as whoever is signed in.
final visitorApiProvider = Provider<SupabaseApi>(
  (ref) => SupabaseApi(
    ref.watch(apiClientProvider),
    readToken: () => ref.read(sessionProvider.notifier).freshToken(),
  ),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(ref.watch(apiClientProvider)),
);

final visitorRepositoryProvider = Provider<VisitorRepository>(
  (ref) => VisitorRepositoryImpl(ref.watch(visitorApiProvider)),
);

final propertyRepositoryProvider = Provider<PropertyRepository>(
  (ref) => PropertyRepositoryImpl(ref.watch(supabaseApiProvider)),
);

final placeRepositoryProvider = Provider<PlaceRepository>(
  (ref) => PlaceRepositoryImpl(ref.watch(supabaseApiProvider)),
);

final projectRepositoryProvider = Provider<ProjectRepository>(
  (ref) => ProjectRepositoryImpl(ref.watch(supabaseApiProvider)),
);

final siteRepositoryProvider = Provider<SiteRepository>(
  (ref) => SiteRepositoryImpl(ref.watch(supabaseApiProvider)),
);
