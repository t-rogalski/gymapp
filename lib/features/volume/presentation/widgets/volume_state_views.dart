import 'package:flutter/material.dart';

/// Friendly error with a retry button.
class VolumeErrorView extends StatelessWidget {
  const VolumeErrorView({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => _MessageView(
    icon: Icons.cloud_off_outlined,
    title: 'Nie udało się policzyć objętości',
    message: 'Sprawdź połączenie i spróbuj ponownie.',
    action: OutlinedButton.icon(
      onPressed: onRetry,
      icon: const Icon(Icons.refresh),
      label: const Text('Spróbuj ponownie'),
    ),
  );
}

/// Plan has no sessions or no exercises yet.
class VolumeEmptyView extends StatelessWidget {
  const VolumeEmptyView({super.key});

  @override
  Widget build(BuildContext context) => const _MessageView(
    icon: Icons.grid_view_outlined,
    title: 'Brak danych do analizy',
    message: 'Dodaj ćwiczenia do treningów, aby zobaczyć objętość mięśni.',
  );
}

class _MessageView extends StatelessWidget {
  const _MessageView({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Icon(icon, size: 32, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(height: 8),
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          if (action != null) ...[const SizedBox(height: 12), action!],
        ],
      ),
    );
  }
}
