import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../training/domain/training_models.dart';
import '../../../training/presentation/providers/training_provider.dart';

class ActiveWorkoutButton extends ConsumerStatefulWidget {
  const ActiveWorkoutButton({required this.progress, super.key});

  final ActivePlanProgressModel progress;

  @override
  ConsumerState<ActiveWorkoutButton> createState() =>
      _ActiveWorkoutButtonState();
}

class _ActiveWorkoutButtonState extends ConsumerState<ActiveWorkoutButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late final Animation<double> _iconScale = Tween<double>(
    begin: 0.92,
    end: 1.08,
  ).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulseController.stop();
    } else if (!_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.progress;
    final weekLabel = progress.mesocycleWeeks == null
        ? 'Tydzień ${progress.currentWeek}'
        : 'Tydzień ${progress.currentWeek}/${progress.mesocycleWeeks}';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.sage, AppColors.sageMid.withValues(alpha: 0.62)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.sageDark.withValues(alpha: 0.16)),
        boxShadow: [
          BoxShadow(
            color: AppColors.sageDark.withValues(alpha: 0.14),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          size: 20,
                          color: AppColors.sageDark,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            progress.planName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.sageDark,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      progress.nextWorkoutName ?? 'Następny trening',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 21,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month_rounded,
                          size: 16,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          weekLabel,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              ScaleTransition(
                scale: _iconScale,
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.cream.withValues(alpha: 0.82),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.fitness_center_rounded,
                    size: 27,
                    color: AppColors.sageDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 60,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.sageDark,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                await context.push(
                  '/training-plans/${progress.planId}/workouts/'
                  '${progress.nextWorkoutId}/session',
                );
                if (context.mounted) {
                  ref.invalidate(activePlanProgressProvider);
                }
              },
              icon: const Icon(Icons.play_arrow_rounded, size: 28),
              label: const Text(
                'Rozpocznij trening',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
