import 'package:flutter/cupertino.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:sizer/sizer.dart';

class VerificationSuccessDialog extends StatelessWidget {
  const VerificationSuccessDialog({super.key});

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
            Text(
              context.l10n.verificationDialog,
              textAlign: TextAlign.center,
              style: context.textTheme.displayMedium?.copyWith(
                  color: ColorValues.primary50
              ),
            ),
            const SizedBox(height: Styles.lgSpacing),
            Image.asset(
              'assets/authentication/img_verification_success.png',
              width: 60.w,
            ),
            const SizedBox(height: Styles.lgSpacing),
            Text(
              context.l10n.verificationDialogSubtitle,
              textAlign: TextAlign.center,
              style: context.textTheme.titleLarge?.copyWith(
                color: ColorValues.primary50,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: Styles.xxsSpacing),
            Text(
              context.l10n.verificationDialogBody,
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
