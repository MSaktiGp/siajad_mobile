import 'package:flutter/cupertino.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';

class CustomAppbarDivider extends StatelessWidget {
  const CustomAppbarDivider({super.key, this.hasPadding = true});

  final bool hasPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: Styles.smPadding,
        left: hasPadding ? Styles.xlPadding : 0,
        right: hasPadding ? Styles.xlPadding : 0,
      ),
      child: Row(
        spacing: 36,
        children: [
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: ColorValues.base70,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: ColorValues.base70,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
