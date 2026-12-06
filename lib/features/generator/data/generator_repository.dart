import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/generated_plan.dart';
import '../domain/generator_config.dart';

part 'generator_repository.g.dart';

class GeneratorRepository {
  GeneratorRepository(this._dio);

  final Dio _dio;

  Future<GeneratedPlan> generate(GeneratorConfig config) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/generate/',
        data: {
          'training_days': config.daysPerWeek,
          'experience_level': config.level,
          'goals': config.goals,
          'available_equipment': config.availableEquipment,
          'injured_joints': config.injuredJoints,
        },
      );
      final data = response.data;
      if (data == null) {
        throw ApiException('Generator zwrócił pustą odpowiedź.');
      }
      return GeneratedPlan.fromJson(data);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

@Riverpod(keepAlive: true)
GeneratorRepository generatorRepository(GeneratorRepositoryRef ref) =>
    GeneratorRepository(ref.watch(dioProvider));
