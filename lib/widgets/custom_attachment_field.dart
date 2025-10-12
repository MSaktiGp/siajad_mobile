import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class CustomAttachmentField extends StatefulWidget {
  const CustomAttachmentField({
    super.key,
    this.label,
    this.isOptional = true,
    this.message,
    this.onFilePicked,
  });

  final String? label;
  final String? message;
  final bool isOptional;
  final void Function(XFile?)? onFilePicked;

  @override
  State<CustomAttachmentField> createState() => _CustomAttachmentFieldState();
}

class _CustomAttachmentFieldState extends State<CustomAttachmentField> {
  XFile? _pickedFile;

  void _pickFile() {
    FilePicker.platform.pickFiles().then((result) {
      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _pickedFile = result.xFiles.first;
        });
      }
      widget.onFilePicked?.call(_pickedFile);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Styles.xsSpacing,
      children: [
        RichText(
          text: TextSpan(
            text: widget.label ?? context.l10n.attachFile,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: ColorValues.base100,
            ),
            children: [
              if (widget.isOptional)
                TextSpan(
                  text: ' (${context.l10n.optional})',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: ColorValues.base70,
                  ),
                ),
            ],
          ),
        ),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: ColorValues.white,
            borderRadius: BorderRadius.circular(Styles.mdRadius),
            border: Border.all(color: ColorValues.base60),
          ),
          child: GestureDetector(
            onTap: _pickFile,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Styles.smPadding,
                  ),
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: ColorValues.base60.withAlpha(48),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(Styles.mdRadius),
                      bottomLeft: Radius.circular(Styles.mdRadius),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      context.l10n.chooseFile,
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  height: double.infinity,
                  color: ColorValues.base90,
                ),
                // File Name Display
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Styles.smPadding,
                    ),
                    child: Text(
                      _pickedFile?.name ?? context.l10n.noFileChosen,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: _pickedFile?.name == null
                            ? ColorValues.base70
                            : ColorValues.text50,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.message != null)
          Text(
            widget.message!,
            style: context.textTheme.labelLarge?.copyWith(
              color: ColorValues.base70,
            ),
          ),
      ],
    );
  }
}
