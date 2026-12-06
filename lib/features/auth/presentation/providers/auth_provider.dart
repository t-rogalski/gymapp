import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/user_model.dart';
import '../../data/auth_repository.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<UserModel?> build() =>
      ref.read(authRepositoryProvider).restoreSession();

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref
          .read(authRepositoryProvider)
          .login(username: username, password: password),
    );
  }

  Future<void> register({
    required String username,
    required String password,
    required int birthYear,
    required int heightCm,
    required double weightKg,
    required String experienceLevel,
    required String goal,
    required List<String> availableEquipment,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref
          .read(authRepositoryProvider)
          .register(
            username: username,
            password: password,
            birthYear: birthYear,
            heightCm: heightCm,
            weightKg: weightKg,
            experienceLevel: experienceLevel,
            goal: goal,
            availableEquipment: availableEquipment,
          ),
    );
  }

  Future<void> updateProfile({
    required int birthYear,
    required int heightCm,
    required double weightKg,
    required String experienceLevel,
    required String goal,
    required List<String> availableEquipment,
  }) async {
    final user = await ref
        .read(authRepositoryProvider)
        .updateProfile(
          birthYear: birthYear,
          heightCm: heightCm,
          weightKg: weightKg,
          experienceLevel: experienceLevel,
          goal: goal,
          availableEquipment: availableEquipment,
        );
    state = AsyncData(user);
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }

  /// Wołane przez interceptor, gdy refresh token jest nieważny.
  void sessionExpired() => state = const AsyncData(null);
}

@riverpod
bool isAuthenticated(IsAuthenticatedRef ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.valueOrNull != null;
}
