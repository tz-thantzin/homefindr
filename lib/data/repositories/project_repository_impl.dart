import '../../core/network/supabase_api.dart';
import '../../domain/models/project.dart';
import '../../domain/repositories/project_repository.dart';
import 'columns.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  const ProjectRepositoryImpl(this._api);

  static const int _maxProjects = 200;

  final SupabaseApi _api;

  /// Row level security already hides unlisted projects and those not confirmed in the last 30
  /// days.
  @override
  Future<List<Project>> all() async {
    final rows = await _api.select(
      'projects',
      query: {
        'select': Columns.project,
        'order': 'created_at.desc,id',
        'photos.order': 'position',
        'limit': '$_maxProjects',
      },
    );
    return rows.map(Project.fromJson).toList();
  }
}
