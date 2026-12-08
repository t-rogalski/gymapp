import 'package:flutter/material.dart';

import '../volume_labels.dart';

/// Pinned left part of a group header row: the group name on one line.
class GroupNameHeader extends StatelessWidget {
  const GroupNameHeader({required this.group, super.key});

  final String group;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Align(
        alignment: Alignment.bottomLeft,
        // One line only: long names (e.g. chest) shrink to fit the pinned
        // column instead of wrapping and being clipped.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.bottomLeft,
          child: Text(
            muscleGroupLabel(group).toUpperCase(),
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
      ),
    );
  }
}
