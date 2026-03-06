import 'package:focusplan/features/projet/data/model/project.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focusplan/features/projet/data/repositories/project_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_cubit.freezed.dart';
part 'project_state.dart';

class ProjectCubit extends Cubit<ProjectState> {
  final ProjectRepository _repository;
  ProjectCubit(this._repository) : super(const ProjectState.initial());

  void test() {
    state.toString();
  }

  Future<void> loadStages(int taskId) async {
    state.maybeWhen(
      loading: () => print('object'),
      orElse: () => print("elses"),
    );
    // 1. On dit à l'UI d'afficher le spinner
    emit(const ProjectState.loading());

    try {
      final stages = await _repository.getProjects() as List<Project>;

      // 2. Si ça marche, on envoie les données
      emit(ProjectState.success(stages));
    } catch (e) {
      // 3. Si ça rate, on envoie l'erreur
      emit(ProjectState.error("Impossible de charger les étapes : $e"));
    }
  }
}
