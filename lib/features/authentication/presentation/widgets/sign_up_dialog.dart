import 'package:flutter/cupertino.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:sizer/sizer.dart';

class SignUpDialog extends StatelessWidget {
  const SignUpDialog({super.key});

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
          spacing: Styles.mdSpacing,
          children: [
            Image.asset(
              'assets/authentication/img_sign_up.png',
              width: 60.w,
            ),
            Text(
              context.l10n.signUpDialog,
              textAlign: TextAlign.center,
              style: context.textTheme.displayMedium?.copyWith(
                color: ColorValues.primary50,
              ),
            ),
            Text(
              context.l10n.signUpDialogBody,
              textAlign: TextAlign.center,
              style: context.textTheme.titleSmall?.copyWith(
                color: ColorValues.base90,
                fontWeight: FontWeight.w600,
              ),
            ),
            CustomButton(
              buttonText: context.l10n.okay,
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
