import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class RegisterCredentialsFields extends StatefulWidget {
  const RegisterCredentialsFields({
    required this.usernameController,
    required this.passwordController,
    required this.confirmController,
    super.key,
  });

  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final TextEditingController confirmController;

  @override
  State<RegisterCredentialsFields> createState() =>
      _RegisterCredentialsFieldsState();
}

class _RegisterCredentialsFieldsState extends State<RegisterCredentialsFields> {
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  int get _passwordStrength {
    final password = widget.passwordController.text;
    if (password.length < 8) return 0;
    final matchedRules = [
      RegExp(r'[A-Z]'),
      RegExp(r'[a-z]'),
      RegExp(r'\d'),
    ].where((pattern) => pattern.hasMatch(password)).length;
    return matchedRules <= 1 ? 1 : matchedRules;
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: widget.usernameController,
          autocorrect: false,
          decoration: const InputDecoration(
            hintText: 'Nazwa użytkownika',
            prefixIcon: Icon(Icons.person_outline),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: widget.passwordController,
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
        if (widget.passwordController.text.isNotEmpty) ...[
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
        TextField(
          controller: widget.confirmController,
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
      ],
    );
  }
}
