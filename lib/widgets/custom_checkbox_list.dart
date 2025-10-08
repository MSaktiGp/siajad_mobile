import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/util/extensions.dart';

class CustomCheckboxList extends StatefulWidget {
  const CustomCheckboxList({
    super.key,
    required this.title,
    required this.options,
    this.onChanged,
  });

  final String title;
  final Map<String, bool> options;
  final Function(Map<String, bool>)? onChanged;

  @override
  State<CustomCheckboxList> createState() => _CustomCheckboxListState();
}

class _CustomCheckboxListState extends State<CustomCheckboxList> {
  late Map<String, bool> _selectedOptions;

  @override
  void initState() {
    super.initState();
    _selectedOptions = Map.from(widget.options);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: context.textTheme.titleLarge?.copyWith(
            color: ColorValues.base100,
          ),
        ),
        const SizedBox(height: 16),
        ...widget.options.keys.map((option) {
          return Padding(
            padding: const EdgeInsets.only(bottom: Styles.xsSpacing),
            child: _CheckboxOption(
              label: option,
              value: _selectedOptions[option] ?? false,
              onChanged: (value) {
                setState(() {
                  _selectedOptions[option] = value ?? false;
                });
                widget.onChanged?.call(_selectedOptions);
              },
            ),
          );
        }).toList(),
      ],
    );
  }
}

class _CheckboxOption extends StatelessWidget {
  const _CheckboxOption({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final Function(bool?) onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: value ? ColorValues.primary70 : Colors.white,
                border: Border.all(
                  color: ColorValues.base60,
                  width: value ? 0 : 2,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: value
                  ? const Icon(
                Icons.check,
                size: 16,
                color: ColorValues.white,
              )
                  : null,
            ),
            const SizedBox(width: 12),
            // Label
            Expanded(
              child: Text(
                label,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: ColorValues.base60,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}