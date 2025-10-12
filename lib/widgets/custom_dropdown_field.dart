import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/util/extensions.dart';

class CustomDropdownField<T> extends StatefulWidget {
  const CustomDropdownField({
    super.key,
    this.isRequired = true,
    this.readOnly = false,
    this.showOptional = false,
    this.isDense = true,
    this.label,
    this.hint,
    this.icon,
    this.onChanged,
    required this.items,
    this.value,
    this.validator,
  });

  final void Function(T?)? onChanged;
  final bool isRequired, isDense, readOnly, showOptional;
  final String? label;
  final String? hint;
  final IconData? icon;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final String? Function(T?)? validator;

  @override
  State<CustomDropdownField<T>> createState() => _CustomDropdownFieldState<T>();
}

class _CustomDropdownFieldState<T> extends State<CustomDropdownField<T>> {
  final ValueNotifier<bool> _isEmpty = ValueNotifier<bool>(true);

  @override
  void initState() {
    super.initState();
    _isEmpty.value = widget.value == null;
  }

  OutlineInputBorder _getBorder({Color color = ColorValues.base60}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(Styles.mdRadius),
      borderSide: BorderSide(color: color, width: 1),
    );
  }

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
              children: [
                // if (widget.isRequired)
                //   const TextSpan(
                //     text: '*',
                //     style: TextStyle(color: ColorValues.danger50),
                //   ),
                // if (widget.showOptional)
                //   TextSpan(
                //     text: ' (${AppLocalizations.of(context).optional})',
                //     style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
                //   ),
              ],
            ),
          ),
        if (widget.label != null) const SizedBox(height: 8),
        if (widget.readOnly) AbsorbPointer(child: _buildTextField()),
        if (!widget.readOnly) _buildTextField(),
      ],
    );
  }

  Widget _buildTextField() {
    return ValueListenableBuilder(
      valueListenable: _isEmpty,
      builder: (context, _, __) {
        return DropdownButtonFormField<T>(
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 24,
            color: ColorValues.base60,
          ),
          items: widget.items,
          onChanged: widget.readOnly ? null : (T? v) {
            setState(() {
              _isEmpty.value = v == null;
            });
            if (widget.onChanged != null) {
              widget.onChanged!(v);
            }
          },
          validator: widget.validator ?? (T? value) {
            if (widget.isRequired && value == null) {
              return 'Cannot be empty';
            }
            return null;
          },
          isExpanded: true,
          style: context.textTheme.bodyLarge,
          value: widget.value,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              vertical: Styles.smPadding,
              horizontal: Styles.mdPadding,
            ),
            hintText: widget.hint,
            hintStyle: context
                .textTheme
                .bodyLarge
                ?.copyWith(
              color: ColorValues.base60,
              fontWeight: FontWeight.w500,
            ),
            filled: true,
            fillColor: widget.readOnly ? ColorValues.base50 : Colors.white,
            border: _getBorder(),
            isDense: widget.isDense,
            focusedBorder: _getBorder(color: ColorValues.primary50),
            enabledBorder: _getBorder(),
            disabledBorder: _getBorder(),
            errorBorder: _getBorder(color: ColorValues.danger50),
            focusedErrorBorder: _getBorder(color: ColorValues.danger50),
            prefixIcon: widget.icon == null
                ? null
                : Icon(
              widget.icon,
              size: 16,
              color: ColorValues.base50,
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 300,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _isEmpty.dispose();
    super.dispose();
  }
}