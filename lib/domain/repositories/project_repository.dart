import '../models/project.dart';

abstract interface class ProjectRepository {
  /// Every project on sale, newest first.
  Future<List<Project>> all();
}
