import 'package:flutter/cupertino.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';

class CustomStepCounter extends StatelessWidget {
  const CustomStepCounter({super.key, this.hasPadding = true, required this.stepLength, required this.completedStep});

  final int stepLength;
  final int completedStep;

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
        children: List.generate(
          stepLength,
          (i) => Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: i < completedStep ? ColorValues.primary70 :  ColorValues.base70,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          )
        ),
      ),
    );
  }
}
