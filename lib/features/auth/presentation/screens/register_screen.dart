import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/auth_provider.dart';
import '../../../../core/network/api_exception.dart';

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
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  static const _goals = {'hypertrophy': 'Hipertrofia', 'strength': 'Siła'};
  static const _equipmentOptions = {
    'barbell': 'Sztanga',
    'dumbbell': 'Hantle',
    'cable': 'Wyciągi',
    'machine': 'Maszyny',
    'pullUpBar': 'Drążek',
  };

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  int get _passwordStrength {
    final p = _passwordController.text;
    if (p.length < 8) return 0;
    final met = [
      RegExp(r'[A-Z]'),
      RegExp(r'[a-z]'),
      RegExp(r'\d'),
    ].where((r) => r.hasMatch(p)).length;
    return met <= 1 ? 1 : met; // 1 = słabe, 2 = średnie, 3 = silne
  }

  Color get _strengthColor {
    switch (_passwordStrength) {
      case 0:
        return Colors.red.shade400;
      case 1:
        return Colors.red.shade300;
      case 2:
        return Colors.amber;
      default:
        return AppColors.sageMid;
    }
  }

  String get _strengthLabel {
    switch (_passwordStrength) {
      case 0:
        return 'Za krótkie';
      case 1:
        return 'Słabe';
      case 2:
        return 'Średnie';
      default:
        return 'Silne';
    }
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

                // Username field
                TextField(
                  controller: _usernameController,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    hintText: 'Nazwa użytkownika',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 16),

                // Password
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Hasło',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                ),
                if (_passwordController.text.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: _passwordStrength / 3,
                          backgroundColor: AppColors.creamDark,
                          color: _strengthColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _strengthLabel,
                        style: TextStyle(fontSize: 12, color: _strengthColor),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),

                // Confirm password
                TextField(
                  controller: _confirmController,
                  obscureText: _obscureConfirm,
                  decoration: InputDecoration(
                    hintText: 'Potwierdź hasło',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirm
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () =>
                          setState(() => _obscureConfirm = !_obscureConfirm),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Quick setup section
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Szybka konfiguracja',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Poziom zaawansowania
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'beginner',
                      label: Text('Początkujący'),
                    ),
                    ButtonSegment(
                      value: 'intermediate',
                      label: Text('Średniozaawansowany'),
                    ),
                    ButtonSegment(
                      value: 'advanced',
                      label: Text('Zaawansowany'),
                    ),
                  ],
                  selected: {_experienceLevel},
                  onSelectionChanged: (v) =>
                      setState(() => _experienceLevel = v.first),
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: AppColors.sage,
                    selectedForegroundColor: AppColors.warmWhite,
                  ),
                ),
                const SizedBox(height: 20),

                // Waga slider
                _SliderField(
                  label: 'Waga',
                  value: _weightKg,
                  min: 40,
                  max: 150,
                  divisions: 220,
                  unit: 'kg',
                  decimals: 1,
                  onChanged: (v) =>
                      setState(() => _weightKg = (v * 10).round() / 10),
                ),
                const SizedBox(height: 8),

                // Wzrost slider
                _SliderField(
                  label: 'Wzrost',
                  value: _heightCm.toDouble(),
                  min: 140,
                  max: 220,
                  divisions: 80,
                  unit: 'cm',
                  onChanged: (v) => setState(() => _heightCm = v.round()),
                ),
                const SizedBox(height: 8),

                // Rok urodzenia slider
                _SliderField(
                  label: 'Rok urodzenia',
                  value: _birthYear.toDouble(),
                  min: 1940,
                  max: (DateTime.now().year - 10).toDouble(),
                  divisions: DateTime.now().year - 10 - 1940,
                  unit: '',
                  onChanged: (v) => setState(() => _birthYear = v.round()),
                ),
                const SizedBox(height: 12),
                const SizedBox(height: 12),

                // Cel
                SegmentedButton<String>(
                  segments: [
                    for (final e in _goals.entries)
                      ButtonSegment(value: e.key, label: Text(e.value)),
                  ],
                  selected: {_goal},
                  onSelectionChanged: (v) => setState(() => _goal = v.first),
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: AppColors.sage,
                    selectedForegroundColor: AppColors.warmWhite,
                  ),
                ),
                const SizedBox(height: 16),

                // Sprzęt
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    children: [
                      for (final e in _equipmentOptions.entries)
                        FilterChip(
                          label: Text(e.value),
                          selected: _equipment.contains(e.key),
                          onSelected: (on) => setState(
                            () => on
                                ? _equipment.add(e.key)
                                : _equipment.remove(e.key),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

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

class _SliderField extends StatelessWidget {
  const _SliderField({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
    this.divisions,
    this.decimals = 0,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final String unit; // np. 'kg', 'cm' albo '' dla roku
  final int? divisions;
  final int decimals; // ile miejsc po przecinku (waga: 1)
  final ValueChanged<double> onChanged;

  String _format(double v) => v.toStringAsFixed(decimals);

  Future<void> _edit(BuildContext context) async {
    final result = await showDialog<double>(
      context: context,
      builder: (_) => _NumberInputDialog(
        title: label,
        initial: value,
        min: min,
        max: max,
        unit: unit,
        decimals: decimals,
      ),
    );
    if (result != null) onChanged(result);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: AppColors.textSecondary)),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => _edit(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    Text(
                      unit.isEmpty ? _format(value) : '${_format(value)} $unit',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.sageDark,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.edit_outlined,
                      size: 14,
                      color: AppColors.sageDark,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          divisions: divisions,
          activeColor: AppColors.sageMid,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _NumberInputDialog extends StatefulWidget {
  const _NumberInputDialog({
    required this.title,
    required this.initial,
    required this.min,
    required this.max,
    required this.unit,
    required this.decimals,
  });

  final String title;
  final double initial;
  final double min;
  final double max;
  final String unit;
  final int decimals;

  @override
  State<_NumberInputDialog> createState() => _NumberInputDialogState();
}

class _NumberInputDialogState extends State<_NumberInputDialog> {
  late final TextEditingController _controller;
  String? _errorText;

  String _format(double v) => v.toStringAsFixed(widget.decimals);

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _format(widget.initial));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final parsed = double.tryParse(
      _controller.text.trim().replaceAll(',', '.'),
    );
    if (parsed == null || parsed < widget.min || parsed > widget.max) {
      setState(() {
        _errorText =
            'Podaj wartość od ${_format(widget.min)} do ${_format(widget.max)}';
      });
      return;
    }
    Navigator.pop(context, parsed);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.numberWithOptions(
          decimal: widget.decimals > 0,
        ),
        decoration: InputDecoration(
          suffixText: widget.unit.isEmpty ? null : widget.unit,
          errorText: _errorText,
        ),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Anuluj'),
        ),
        TextButton(onPressed: _submit, child: const Text('OK')),
      ],
    );
  }
}
