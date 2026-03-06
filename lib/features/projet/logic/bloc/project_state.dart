part of 'project_cubit.dart';

@freezed
abstract class ProjectState with _$ProjectState {
  const factory ProjectState.initial() = _Initial;
  const factory ProjectState.loading() = _Loading;
  const factory ProjectState.success(List<Project> projects) = _Success;
  const factory ProjectState.error(String message) = _Error;
  const factory ProjectState.reset() = _Reset;
}
