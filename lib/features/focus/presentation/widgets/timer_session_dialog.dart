import 'package:flutter/cupertino.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:sizer/sizer.dart';

class TimerSessionDialog extends StatelessWidget {
  const TimerSessionDialog({super.key, required this.isBreak});

  final bool isBreak;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(Styles.xxxlPadding),
        padding: const EdgeInsets.all(Styles.xlPadding),
        decoration: BoxDecoration(
          color: ColorValues.white,
          borderRadius: BorderRadius.circular(Styles.mdRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/timer/img_timer.png',
              width: 60.w,
            ),
            const SizedBox(height: Styles.mdSpacing),
            Text(
              isBreak ? context.l10n.timerBreakDialog : context.l10n.timerWorkDialog,
              textAlign: TextAlign.center,
              style: context.textTheme.displayMedium?.copyWith(
                  color: ColorValues.primary50
              ),
            ),
            const SizedBox(height: Styles.mdSpacing),
            Text(
              isBreak ? context.l10n.timerBreakDialogBody : context.l10n.timerWorkDialogBody,
              textAlign: TextAlign.center,
              style: context.textTheme.titleSmall?.copyWith(
                color: ColorValues.base90,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
