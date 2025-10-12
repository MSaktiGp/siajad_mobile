import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/features/focus/data/focus_model.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_switch_card.dart';

@RoutePage()
class SettingsFocusPage extends StatefulWidget {
  const SettingsFocusPage({super.key});

  @override
  State<SettingsFocusPage> createState() => _SettingsFocusPageState();
}

class _SettingsFocusPageState extends State<SettingsFocusPage> {
  bool _isModeFocus = false;
  bool _isBlockApp = false;
  bool _isMusic = false;
  int _activeTimer = 0;
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  void initState() {
    final user = _cubit.state.user.maybeMap(
      orElse: () => null,
      data: (s) => s.data,
    );
    if (user?.focus != null) {
      final focus = user!.focus!;
      _isModeFocus = focus.focusMode;
      _isBlockApp = focus.blockApp;
      _isMusic = focus.enableMusic;
      _activeTimer = focus.isCountdown ? 0 : 1;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.settingSaveStatus != curr.settingSaveStatus,
      listener: (context, state) {
        state.settingSaveStatus.maybeMap(
          orElse: () {},
          loading: (_) {
            context.loaderOverlay.show();
          },
          data: (v) {
            context.loaderOverlay.hide();
            Navigator.pop(context, context.l10n.settingFocusUpdated);
          },
          error: (e) {
            context.loaderOverlay.hide();
            context.showSnackBar(
              message: e.message,
              isSuccess: false,
            );
          },
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.settingsFocus),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(Styles.xlPadding),
          child: CustomButton(
            buttonText: context.l10n.saveChanges,
            onPressed: () {
              final focus = FocusModel(
                focusMode: _isModeFocus,
                blockApp: _isBlockApp,
                enableMusic: _isMusic,
                isCountdown: _activeTimer == 0,
              );
              _cubit.updateUserFocus(focus);
            },
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(Styles.xlPadding),
          children: [
            _buildModeFocus(),
            const SizedBox(height: Styles.xlSpacing),
            Opacity(
              opacity: _isModeFocus ? 1 : 0.5,
              child: Column(
                children: [
                  _buildStrictMode(),
                  const SizedBox(height: Styles.xlSpacing),
                  _buildTimerMode(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeFocus() {
    return CustomSwitchCard(
      label: context.l10n.modeFocus,
      desc: context.l10n.modeFocusDesc,
      value: _isModeFocus,
      onChanged: (v) {
        setState(() {
          _isModeFocus = v;
        });
      },
    );
  }

  Widget _buildStrictMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.strictMode,
          style: context.textTheme.titleLarge?.copyWith(fontSize: 20),
        ),
        const SizedBox(height: Styles.smSpacing),
        CustomSwitchCard(
          label: context.l10n.blockApp,
          desc: context.l10n.blockAppDesc,
          icon: Icons.app_blocking_outlined,
          isSet: true,
          value: _isBlockApp,
          onChanged: (v) {
            if (_isModeFocus) {
              setState(() {
                _isBlockApp = v;
              });
            }
          },
        ),
        const SizedBox(height: Styles.lgSpacing),
        CustomSwitchCard(
          label: context.l10n.music,
          desc: context.l10n.musicDesc,
          icon: Icons.music_note_outlined,
          isSet: true,
          value: _isMusic,
          onChanged: (v) {
            if (_isModeFocus) {
              setState(() {
                _isMusic = v;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildTimerMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.timerMode,
          style: context.textTheme.titleLarge?.copyWith(fontSize: 20),
        ),
        const SizedBox(height: Styles.smSpacing),
        _buildTimerCount(
          isCountDown: true,
          isSelected: _activeTimer == 0,
        ),
        const SizedBox(height: Styles.lgSpacing),
        _buildTimerCount(
          isCountDown: false,
          isSelected: _activeTimer == 1,
        ),
      ],
    );
  }

  Widget _buildTimerCount({
    required bool isCountDown,
    required bool isSelected,
  }) {
    String timeLeft = isCountDown ? '25:00' : '00:00';
    String timeRight = isCountDown ? '00:00' : '∞';
    String desc = isCountDown
        ? context.l10n.countDown
        : context.l10n.startCounting;
    IconData icon = isCountDown
        ? Icons.chevron_right_rounded
        : Icons.chevron_left_rounded;
    Color bgColor = isSelected ? ColorValues.primary50 : ColorValues.white;
    Color textColor = isSelected ? ColorValues.white : ColorValues.base100;

    return GestureDetector(
      onTap: () {
        if (_isModeFocus && !isSelected) {
          setState(() {
            _activeTimer = isCountDown ? 0 : 1;
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(Styles.smPadding),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(Styles.mdRadius),
          boxShadow: [
            BoxShadow(
              color: ColorValues.primary50.withAlpha(15),
              blurRadius: 10,
              offset: const Offset(4, 4),
            ),
          ],
        ),
        child: Row(
          spacing: Styles.xsSpacing,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        timeLeft,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleLarge?.copyWith(
                          color: textColor,
                        ),
                      ),
                      Stack(
                        children: [
                          Icon(
                            icon,
                            color: isCountDown
                                ? ColorValues.primary70
                                : ColorValues.primary50,
                            size: Styles.mdIcon,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Icon(
                              icon,
                              color: isCountDown
                                  ? ColorValues.primary50
                                  : ColorValues.primary70,
                              size: Styles.mdIcon,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8 * 2),
                            child: Icon(
                              icon,
                              color: isCountDown
                                  ? ColorValues.primary70
                                  : ColorValues.primary50,
                              size: Styles.mdIcon,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        timeRight,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleLarge?.copyWith(
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    desc,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_rounded,
                color: textColor,
                size: Styles.mdIcon,
              )
            else
              AbsorbPointer(
                child: Switch(
                  value: false,
                  onChanged: (v) {},
                  inactiveThumbColor: ColorValues.base100,
                  inactiveTrackColor: ColorValues.base60,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
