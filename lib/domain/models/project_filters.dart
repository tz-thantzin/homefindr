import 'city.dart';
import 'project.dart';

enum ProjectReadiness { now, later }

/// Which new projects a page shows. The address holds it, like that of a search.
class ProjectFilters {
  const ProjectFilters({this.cityId = City.firstId, this.kind, this.readiness});

  factory ProjectFilters.fromQuery(String cityId, Map<String, String> query) => ProjectFilters(
    cityId: cityId,
    kind: kinds.contains(query['kind']) ? query['kind'] : null,
    readiness: ProjectReadiness.values.asNameMap()[query['ready']],
  );

  static const List<String> kinds = ['condo', 'house', 'townhouse'];

  final String cityId;

  /// One of [kinds], or null for all of them.
  final String? kind;
  final ProjectReadiness? readiness;

  ProjectFilters withKind(String? kind) =>
      ProjectFilters(cityId: cityId, kind: kind, readiness: readiness);

  ProjectFilters withReadiness(ProjectReadiness? readiness) =>
      ProjectFilters(cityId: cityId, kind: kind, readiness: readiness);

  bool matches(Project project) =>
      project.cityId == cityId &&
      (kind == null || project.kind == kind) &&
      (readiness == null || project.isReady == (readiness == ProjectReadiness.now));

  Map<String, String> toQuery() => {
    if (cityId != City.firstId) 'city': cityId,
    'kind': ?kind,
    'ready': ?readiness?.name,
  };
}
