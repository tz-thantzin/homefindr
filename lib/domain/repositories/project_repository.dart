import '../models/project.dart';

abstract interface class ProjectRepository {
  /// Every project on sale, the newest first.
  Future<List<Project>> all();
}
