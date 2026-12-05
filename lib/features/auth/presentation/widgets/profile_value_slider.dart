import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ProfileValueSlider extends StatelessWidget {
  const ProfileValueSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
    this.divisions,
    this.decimals = 0,
    super.key,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final String unit;
  final int? divisions;
  final int decimals;
  final ValueChanged<double> onChanged;

  String _format(double number) => number.toStringAsFixed(decimals);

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

  String _format(double number) => number.toStringAsFixed(widget.decimals);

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
    final value = double.tryParse(_controller.text.trim().replaceAll(',', '.'));
    if (value == null || value < widget.min || value > widget.max) {
      setState(() {
        _errorText =
            'Podaj wartość od ${_format(widget.min)} do ${_format(widget.max)}';
      });
      return;
    }
    Navigator.pop(context, value);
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
