import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/generator_config.dart';

part 'generator_provider.g.dart';

@riverpod
class GeneratorNotifier extends _$GeneratorNotifier {
  @override
  GeneratorConfig build() => const GeneratorConfig();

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

  void updateSessionMinutes(int minutes) {
    state = state.copyWith(sessionMinutes: minutes);
  }

  void updateInjuredJoints(List<String> joints) {
    state = state.copyWith(injuredJoints: joints);
  }
}
