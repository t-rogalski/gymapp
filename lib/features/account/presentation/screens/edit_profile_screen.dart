import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../widgets/edit_profile_form.dart';

class EditProfileScreen extends ConsumerWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final user = authState.valueOrNull;

    if (authState.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (authState.hasError) {
      return Scaffold(
        appBar: AppBar(title: const Text('Edytuj profil')),
        body: const Center(
          child: Text('Nie udało się wczytać profilu. Spróbuj ponownie.'),
        ),
      );
    }
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Brak danych profilu.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edytuj profil'),
        foregroundColor: AppColors.textPrimary,
        backgroundColor: AppColors.cream,
      ),
      body: EditProfileForm(user: user),
    );
  }
}
