import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class CustomSwitchCard extends StatefulWidget {
  const CustomSwitchCard({required this.label, this.isOptional = false, required this.value, super.key, this.desc, this.onChanged, this.isSet, this.icon});

  final String label;
  final String? desc;
  final bool isOptional;
  final bool value;
  final bool? isSet;
  final IconData? icon;
  final Function(bool)? onChanged;

  @override
  State<CustomSwitchCard> createState() => _CustomSwitchCardState();
}

class _CustomSwitchCardState extends State<CustomSwitchCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Styles.smPadding),
      decoration: BoxDecoration(
          color: ColorValues.white,
          borderRadius: BorderRadius.circular(Styles.mdRadius),
          boxShadow: [
            BoxShadow(
              color: ColorValues.primary50.withAlpha(15),
              blurRadius: 10,
              offset: const Offset(4, 4),
            )
          ]
      ),
      child: Row(
        spacing: Styles.mdSpacing,
        children: [
          if (widget.icon != null) Icon(
            widget.icon!,
            size: Styles.mdIcon,
            color: ColorValues.primary50,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    text: widget.label,
                    style: context.textTheme.titleLarge?.copyWith(
                      color: ColorValues.base100,
                    ),
                    children: [
                      if (widget.isOptional)
                        TextSpan(
                          text: ' (${context.l10n.optional})',
                          style: context.textTheme.bodyLarge?.copyWith(
                            color: ColorValues.base70,
                          ),
                        ),
                    ],
                  ),
                ),
                if (widget.desc != null) Text(
                  widget.desc!,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: ColorValues.base90,
                  ),
                ),
                if (widget.isSet == true) Text(
                  context.l10n.set,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: ColorValues.danger50,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: widget.value,
            onChanged: widget.onChanged,
            activeColor: ColorValues.primary50,
            inactiveThumbColor: ColorValues.base100,
            inactiveTrackColor: ColorValues.base60,
          )
        ],
      ),
    );
  }
}
