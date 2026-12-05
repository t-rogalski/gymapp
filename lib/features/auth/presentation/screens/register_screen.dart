import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/auth_provider.dart';
import '../../../../core/network/api_exception.dart';
import '../widgets/register_credentials_fields.dart';
import '../widgets/register_profile_fields.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  String _experienceLevel = 'beginner';
  String _goal = 'hypertrophy';
  final Set<String> _equipment = {'dumbbell'};
  double _weightKg = 75.0;
  int _heightCm = 175;
  int _birthYear = 2000;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validate() {
    if (!RegExp(
      r'^[a-zA-Z0-9_]{3,30}$',
    ).hasMatch(_usernameController.text.trim())) {
      return 'Nazwa użytkownika: 3–30 znaków (litery, cyfry, _)';
    }
    final p = _passwordController.text;
    if (p.length < 8) return 'Hasło musi mieć min. 8 znaków';
    if (!RegExp(r'[A-Z]').hasMatch(p) ||
        !RegExp(r'[a-z]').hasMatch(p) ||
        !RegExp(r'\d').hasMatch(p)) {
      return 'Hasło musi zawierać wielką i małą literę oraz cyfrę';
    }
    if (p != _confirmController.text) return 'Hasła nie są zgodne';
    return null;
  }

  Future<void> _register() async {
    final error = _validate();
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.red.shade400),
      );
      return;
    }

    setState(() => _isLoading = true);

    await ref
        .read(authNotifierProvider.notifier)
        .register(
          username: _usernameController.text.trim(),
          password: _passwordController.text,
          birthYear: _birthYear,
          heightCm: _heightCm,
          weightKg: _weightKg,
          experienceLevel: _experienceLevel,
          goal: _goal,
          availableEquipment: _equipment.toList(),
        );

    if (!mounted) return;
    setState(() => _isLoading = false);

    final authState = ref.read(authNotifierProvider);
    if (authState.hasError) {
      final err = authState.error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            err is ApiException ? err.message : 'Coś poszło nie tak',
          ),
          backgroundColor: Colors.red.shade400,
        ),
      );
    }
    // nawigacja: GoRouter redirect + refreshListenable
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  'Utwórz konto',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 32),

                RegisterCredentialsFields(
                  usernameController: _usernameController,
                  passwordController: _passwordController,
                  confirmController: _confirmController,
                ),
                RegisterProfileFields(
                  experienceLevel: _experienceLevel,
                  onExperienceLevelChanged: (value) =>
                      setState(() => _experienceLevel = value),
                  weightKg: _weightKg,
                  onWeightChanged: (value) => setState(
                    () => _weightKg = (value * 10).round() / 10,
                  ),
                  heightCm: _heightCm,
                  onHeightChanged: (value) =>
                      setState(() => _heightCm = value),
                  birthYear: _birthYear,
                  onBirthYearChanged: (value) =>
                      setState(() => _birthYear = value),
                  goal: _goal,
                  onGoalChanged: (value) => setState(() => _goal = value),
                  equipment: _equipment,
                  onEquipmentChanged: (equipment) => setState(() {
                    _equipment
                      ..clear()
                      ..addAll(equipment);
                  }),
                ),

                // Register button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _register,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.warmWhite,
                            ),
                          )
                        : const Text('Utwórz konto'),
                  ),
                ),
                const SizedBox(height: 16),

                // Login link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Masz już konto? ',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    GestureDetector(
                      onTap: () => context.go('/login'),
                      child: const Text(
                        'Zaloguj się →',
                        style: TextStyle(
                          color: AppColors.sageDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
