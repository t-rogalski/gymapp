import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/domain/user_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/widgets/profile_selection_fields.dart';
import '../../../auth/presentation/widgets/profile_value_slider.dart';

class EditProfileForm extends ConsumerStatefulWidget {
  const EditProfileForm({required this.user, super.key});

  final UserModel user;

  @override
  ConsumerState<EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends ConsumerState<EditProfileForm> {
  late double _weightKg = widget.user.weightKg;
  late double _heightCm = widget.user.heightCm.toDouble();
  late double _birthYear = widget.user.birthYear.toDouble();
  late String _experienceLevel = widget.user.experienceLevel;
  late String _goal = widget.user.goal;
  late Set<String> _equipment = widget.user.availableEquipment.toSet();
  bool _isSaving = false;

  Future<void> _save() async {
    setState(() => _isSaving = true);
    try {
      await ref
          .read(authNotifierProvider.notifier)
          .updateProfile(
            birthYear: _birthYear.round(),
            heightCm: _heightCm.round(),
            weightKg: _weightKg,
            experienceLevel: _experienceLevel,
            goal: _goal,
            availableEquipment: _equipment.toList(),
          );
      if (mounted) context.go('/account');
    } on ApiException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message)));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final yearMin = _birthYear < 1940 ? _birthYear : 1940.0;
    final yearMax = _birthYear > DateTime.now().year - 10
        ? _birthYear
        : (DateTime.now().year - 10).toDouble();
    final weightMin = _weightKg < 40 ? _weightKg : 40.0;
    final weightMax = _weightKg > 150 ? _weightKg : 150.0;
    final heightMin = _heightCm < 140 ? _heightCm : 140.0;
    final heightMax = _heightCm > 220 ? _heightCm : 220.0;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Poziom zaawansowania'),
        const SizedBox(height: 8),
        ProfileExperienceSelector(
          selected: _experienceLevel,
          onChanged: (value) => setState(() => _experienceLevel = value),
        ),
        const SizedBox(height: 20),
        ProfileValueSlider(
          label: 'Waga',
          value: _weightKg,
          min: weightMin,
          max: weightMax,
          divisions: ((weightMax - weightMin) * 2).round(),
          unit: 'kg',
          decimals: 1,
          onChanged: (value) =>
              setState(() => _weightKg = (value * 10).round() / 10),
        ),
        const SizedBox(height: 8),
        ProfileValueSlider(
          label: 'Wzrost',
          value: _heightCm,
          min: heightMin,
          max: heightMax,
          divisions: (heightMax - heightMin).round(),
          unit: 'cm',
          onChanged: (value) =>
              setState(() => _heightCm = value.roundToDouble()),
        ),
        const SizedBox(height: 8),
        ProfileValueSlider(
          label: 'Rok urodzenia',
          value: _birthYear,
          min: yearMin,
          max: yearMax,
          divisions: (yearMax - yearMin).round(),
          unit: '',
          onChanged: (value) =>
              setState(() => _birthYear = value.roundToDouble()),
        ),
        const SizedBox(height: 20),
        const Text('Cel'),
        const SizedBox(height: 8),
        ProfileGoalSelector(
          selected: _goal,
          onChanged: (value) => setState(() => _goal = value),
        ),
        const SizedBox(height: 16),
        const Text('Dostępny sprzęt'),
        const SizedBox(height: 8),
        ProfileEquipmentSelector(
          selected: _equipment,
          onChanged: (equipment) => setState(() => _equipment = equipment),
        ),
        const SizedBox(height: 28),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: _isSaving ? null : _save,
            child: _isSaving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.warmWhite,
                    ),
                  )
                : const Text('Zapisz zmiany'),
          ),
        ),
      ],
    );
  }
}
