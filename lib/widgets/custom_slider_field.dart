import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';

class CustomSliderField extends StatefulWidget {
  const CustomSliderField({
    super.key,
    this.label,
    required this.min,
    required this.max,
    required this.value,
    required this.divisions,
    this.validator,
    this.onChanged,
  });

  final String? label;
  final double min;
  final double max;
  final double value;
  final int divisions;
  final String? Function(double?)? validator;
  final void Function(double)? onChanged;

  @override
  State<CustomSliderField> createState() => _CustomSliderFieldState();
}

class _CustomSliderFieldState extends State<CustomSliderField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          RichText(
            text: TextSpan(
              text: widget.label,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: ColorValues.base100,
              ),
            ),
          ),
        if (widget.label != null) const SizedBox(height: 8),
        Slider(
          value: widget.value,
          min: widget.min,
          max: widget.max,
          divisions: widget.divisions,
          label: widget.value.round().toString(),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
