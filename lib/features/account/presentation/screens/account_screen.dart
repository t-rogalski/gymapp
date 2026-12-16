import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../widgets/account_widgets.dart';

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  bool _isLoggingOut = false;

  Future<void> _logout() async {
    if (_isLoggingOut) return;
    setState(() => _isLoggingOut = true);

    await ref.read(authNotifierProvider.notifier).logout();

    // Po zmianie stanu router sam przeniesie na /login i ten ekran zostanie
    // usunięty, więc nie wolno wołać setState na odmontowanym widgetcie.
    if (!mounted) return;
    setState(() => _isLoggingOut = false);
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authNotifierProvider).valueOrNull;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // Profile header
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.sageMid,
                    child: Text(
                      user?.initials ?? 'U',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.warmWhite,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user?.username ?? 'Użytkownik',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => context.push('/account/edit'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.sageDark,
                      side: const BorderSide(color: AppColors.sage),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Edytuj profil'),
                  ),
                  const SizedBox(height: 24),

                  // Stats pills
                  Wrap(
                    alignment: WrapAlignment.spaceEvenly,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      AccountStatPill(
                        label: 'Waga',
                        value: user == null ? '—' : '${user.weightKg} kg',
                      ),
                      AccountStatPill(
                        label: 'Wzrost',
                        value: user == null ? '—' : '${user.heightCm} cm',
                      ),
                      AccountStatPill(
                        label: 'Cel',
                        value: _goalLabel(user?.goal),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Training profile section
                  const AccountSectionLabel('PROFIL TRENINGOWY'),
                  AccountInfoTile(
                    icon: Icons.trending_up,
                    title: 'Poziom zaawansowania',
                    value: _levelLabel(user?.experienceLevel),
                  ),
                  AccountInfoTile(
                    icon: Icons.fitness_center,
                    title: 'Dostępny sprzęt',
                    value: _listLabel(user?.availableEquipment, _equipmentLabels),
                  ),
                  AccountInfoTile(
                    icon: Icons.healing_outlined,
                    title: 'Kontuzje',
                    value: _listLabel(user?.injuries, _injuryLabels, empty: 'Brak'),
                  ),
                  const SizedBox(height: 24),

                  // Logout button
                  TextButton(
                    onPressed: _isLoggingOut ? null : _logout,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.red.shade400,
                    ),
                    child: const Text('Wyloguj się'),
                  ),
                ],
              ),
            ),
          ),
          // Nakładka ze spinnerem blokująca ekran
          if (_isLoggingOut)
            const Center(
              child: CircularProgressIndicator(color: AppColors.sageMid),
            ),
        ],
      ),
    );
  }
}

String _goalLabel(String? goal) => switch (goal) {
  'hypertrophy' => 'Hipertrofia',
  'strength' => 'Siła',
  _ => 'Nie ustawiono',
};

String _levelLabel(String? level) => switch (level) {
  'beginner' => 'Początkujący',
  'intermediate' => 'Średniozaawansowany',
  'advanced' => 'Zaawansowany',
  _ => 'Nie ustawiono',
};

const _equipmentLabels = {
  'barbell': 'Sztanga',
  'dumbbell': 'Hantle',
  'machine': 'Maszyny',
  'cable': 'Wyciąg',
  'pull_up_bar': 'Drążek',
  'pullUpBar': 'Drążek',
};

const _injuryLabels = {
  'shoulder': 'Bark',
  'elbow': 'Łokieć',
  'knee': 'Kolano',
  'lower_back': 'Dolny odcinek pleców',
};

String _listLabel(
  List<String>? items,
  Map<String, String> labels, {
  String empty = 'Nie ustawiono',
}) {
  if (items == null || items.isEmpty) return empty;
  return items.map((item) => labels[item] ?? item).join(', ');
}
