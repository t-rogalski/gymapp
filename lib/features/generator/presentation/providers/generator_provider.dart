import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/generator_config.dart';

part 'generator_provider.g.dart';

@riverpod
class GeneratorNotifier extends _$GeneratorNotifier {
  @override
  GeneratorConfig build() {
    final user = ref.watch(authNotifierProvider).valueOrNull;
    final goals = switch (user?.goal) {
      'hypertrophy' => <String>['hypertrophy'],
      'strength' => <String>['strength'],
      _ => <String>[],
    };
    const supportedEquipment = {
      'barbell',
      'dumbbell',
      'machine',
      'cable',
      'pull_up_bar',
    };
    final equipment =
        user?.availableEquipment
            .where(supportedEquipment.contains)
            .toSet()
            .toList() ??
        <String>[];
    const supportedJoints = {'shoulder', 'elbow', 'knee', 'lower_back'};
    final injuredJoints =
        user?.injuries.where(supportedJoints.contains).toSet().toList() ??
        <String>[];
    // The generator has two levels; "advanced" uses the intermediate rules.
    final level = user?.experienceLevel == 'beginner'
        ? 'beginner'
        : 'intermediate';
    return GeneratorConfig(
      goals: goals,
      level: level,
      availableEquipment: equipment,
      injuredJoints: injuredJoints,
    );
  }

  void updateGoals(List<String> goals) {
    state = state.copyWith(goals: goals);
  }

  void updateLevel(String level) {
    state = state.copyWith(level: level);
  }

  void updateDays(int days) {
    state = state.copyWith(daysPerWeek: days);
  }

  void updateEquipment(List<String> equipment) {
    state = state.copyWith(availableEquipment: equipment);
  }

  void updateInjuredJoints(List<String> joints) {
    state = state.copyWith(injuredJoints: joints);
  }
}
