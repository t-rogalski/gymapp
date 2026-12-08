import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../training/domain/training_models.dart';
import '../domain/plan_volume.dart';
import 'volume_preview_payload.dart';

part 'volume_repository.g.dart';

class VolumeRepository {
  VolumeRepository(this._dio);

  final Dio _dio;

  Future<PlanVolume> fetchPlanVolume(int planId) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/plans/$planId/volume/',
      );
      final data = response.data;
      if (data == null) throw ApiException('Brak danych o objętości planu.');
      return PlanVolume.fromJson(data);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  /// Volume of an unsaved plan (editor preview); nothing is stored.
  Future<PlanVolume> previewVolume(
    List<WorkoutDraft> workouts, {
    String? goal,
    String? experienceLevel,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/volume/preview/',
        data: volumePreviewPayload(
          workouts,
          goal: goal,
          experienceLevel: experienceLevel,
        ),
      );
      final data = response.data;
      if (data == null) throw ApiException('Brak danych o objętości planu.');
      return PlanVolume.fromJson(data);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

@Riverpod(keepAlive: true)
VolumeRepository volumeRepository(VolumeRepositoryRef ref) =>
    VolumeRepository(ref.watch(dioProvider));
