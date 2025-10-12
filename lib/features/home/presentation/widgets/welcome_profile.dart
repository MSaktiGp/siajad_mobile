import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class WelcomeProfile extends StatefulWidget {
  const WelcomeProfile({super.key});

  @override
  State<WelcomeProfile> createState() => _WelcomeProfileState();
}

class _WelcomeProfileState extends State<WelcomeProfile> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (prev, curr) => prev.user != curr.user,
      builder: (context, state) {
        final user = state.user.maybeMap(
          orElse: () => null,
          data: (s) => s.data,
        );
        if (user == null) {
          return const CircularProgressIndicator();
        }
        final imageUrl = user.imageUrl;
        ;
        return Container(
          padding: const EdgeInsets.symmetric(
            vertical: Styles.lgPadding,
            horizontal: Styles.xlPadding,
          ),
          decoration: BoxDecoration(
            color: ColorValues.white,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(Styles.xlRadius),
              bottomRight: Radius.circular(Styles.xlRadius),
            ),
            boxShadow: [
              BoxShadow(
                color: ColorValues.black.withAlpha(25),
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            spacing: Styles.smSpacing,
            children: [
              CircleAvatar(
                radius: Styles.xxlRadius,
                backgroundColor: ColorValues.primary50.withAlpha(48),
                backgroundImage: imageUrl != null
                    ? NetworkImage(imageUrl)
                    : null,
                child: imageUrl == null
                    ? const Icon(Icons.person, color: ColorValues.primary50)
                    : null,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Styles.xxsSpacing,
                  children: [
                    Text(
                      context.l10n.welcome.toUpperCase(),
                      style: context.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: ColorValues.primary50,
                      ),
                    ),
                    Text(
                      user.detail?.fullName ?? 'User',
                      style: context.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: ColorValues.primary50,
                      ),
                    ),
                  ],
                ),
              ),
              /*InkWell(
                onTap: () {},
                child: const Icon(
                  IconsaxPlusLinear.notification,
                  size: Styles.lgIcon,
                  color: ColorValues.primary50,
                ),
              ),*/
            ],
          ),
        );
      },
    );
  }
}
