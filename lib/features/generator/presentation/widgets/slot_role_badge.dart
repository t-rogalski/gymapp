import 'package:flutter/material.dart';

import '../../domain/slot_role.dart';

/// Small chip naming the slot's role in the session; hidden for unknown roles.
class SlotRoleBadge extends StatelessWidget {
  const SlotRoleBadge({required this.role, super.key});

  final SlotRole role;

  static String label(SlotRole role) => switch (role) {
    SlotRole.primary => 'Główne',
    SlotRole.secondary => 'Uzupełniające',
    SlotRole.accessory => 'Akcesoryjne',
    SlotRole.unknown => '',
  };

  @override
  Widget build(BuildContext context) {
    if (role == SlotRole.unknown) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final (background, foreground) = switch (role) {
      SlotRole.primary => (scheme.primaryContainer, scheme.onPrimaryContainer),
      SlotRole.secondary => (
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
      _ => (scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        child: Text(
          label(role),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: foreground,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
