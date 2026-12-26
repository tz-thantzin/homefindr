import '../../core/network/supabase_api.dart';
import '../../domain/models/project.dart';
import '../../domain/repositories/project_repository.dart';
import 'columns.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  const ProjectRepositoryImpl(this._api);

  static const int _most = 200;

  final SupabaseApi _api;

  /// Row level security leaves out what is hidden and what nobody confirmed for 30 days.
  @override
  Future<List<Project>> all() async {
    final rows = await _api.select(
      'projects',
      query: {
        'select': Columns.project,
        'order': 'created_at.desc,id',
        'photos.order': 'position',
        'limit': '$_most',
      },
    );
    return rows.map(Project.fromJson).toList();
  }
}
