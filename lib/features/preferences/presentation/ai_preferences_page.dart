import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_checkbox_list.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';

@RoutePage()
class AiPreferencesPage extends StatefulWidget {
  const AiPreferencesPage({super.key});

  @override
  State<AiPreferencesPage> createState() => _AiPreferencesPageState();
}

class _AiPreferencesPageState extends State<AiPreferencesPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _targetGpaController = TextEditingController();
  Map<String, bool> _mainGoal = DbHelper.generateMainGoals()
      .map((e) => e)
      .fold<Map<String, bool>>(
    {},
        (previousValue, element) {
      previousValue[element] = false;
      return previousValue;
    },
  );
  Map<String, bool> _desiredAi = DbHelper.generateAIStyles()
      .map((e) => e)
      .fold<Map<String, bool>>(
    {},
        (previousValue, element) {
      previousValue[element] = false;
      return previousValue;
    },
  );
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = _cubit.state.user.maybeMap(
        orElse: () => null,
        data: (s) => s.data,
      );
      if (user != null) {
        final detail = user.detail;
        _targetGpaController.text = detail?.targetGPA.toString() ?? '';
        if (detail != null) {
          for (final data in detail.mainGoals) {
            if (_mainGoal.containsKey(data)) {
              _mainGoal[data] = true;
            }
          }
          for (final data in detail.desiredAIStyles) {
            if (_desiredAi.containsKey(data)) {
              _desiredAi[data] = true;
            }
          }
        }
        if (mounted) {
          setState(() {

          });
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.user != curr.user,
      listener: (context, state) {
        state.user.maybeMap(
          orElse: () {},
          loading: (_) {
            context.loaderOverlay.show();
          },
          error: (e) {
            context.loaderOverlay.hide();
            context.showSnackBar(message: e.message, isSuccess: false);
          },
          data: (s) {
            context.loaderOverlay.hide();
            Navigator.of(context).pop(context.l10n.goalsAndPreferencesUpdated);
          },
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.goalsAndAiPreferences),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(Styles.xlPadding),
            children: [
              Text(
                context.l10n.studyHabits,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: ColorValues.primary70,
                ),
              ),
              const SizedBox(height: Styles.xsSpacing),
              Text(
                context.l10n.editProfileDesc,
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: Styles.lgSpacing),
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: Styles.mdSpacing,
                children: [
                  CustomTextField(
                    controller: _targetGpaController,
                    label: context.l10n.targetGpa,
                    hint: context.l10n.targetGpaHint,
                    textInputType:
                    const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: Validator(
                      context: context,
                    ).emptyValidator,
                  ),
                  CustomCheckboxList(
                    key: UniqueKey(),
                    title: context.l10n.yourMainGoalForUsingSiajad,
                    options: _mainGoal,
                    onChanged: (options) {
                      setState(() {
                        _mainGoal = options;
                      });
                    },
                  ),
                  CustomCheckboxList(
                    key: UniqueKey(),
                    title: context.l10n.desiredAiAssistantStyle,
                    options: _desiredAi,
                    onChanged: (options) {
                      setState(() {
                        _desiredAi = options;
                      });
                    },
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Styles.smSpacing,
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: ColorValues.primary50,
                        size: Styles.mdIcon,
                      ),
                      Expanded(
                        child: Text(
                          context.l10n.onBoardingTnC,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: Styles.lgSpacing),
              Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: Styles.xsSpacing,
                  children: [
                    CustomButton(
                      buttonText: context.l10n.cancel,
                      backgroundColor: ColorValues.danger70,
                      borderColor: ColorValues.danger70,
                      padding: const EdgeInsets.symmetric(
                        horizontal: Styles.mdPadding,
                      ),
                      isWrapped: true,
                      minHeight: 35,
                      fontSize: 16,
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    CustomButton(
                      buttonText: context.l10n.saveChanges,
                      padding: const EdgeInsets.symmetric(
                        horizontal: Styles.mdPadding,
                      ),
                      isWrapped: true,
                      minHeight: 35,
                      fontSize: 16,
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? true) {
                          final selectedMainGoals = _mainGoal.entries
                              .where((entry) => entry.value)
                              .map((entry) => entry.key)
                              .toList();
                          final selectedDesiredAi = _desiredAi.entries
                              .where((entry) => entry.value)
                              .map((entry) => entry.key)
                              .toList();
                          final targetGpa = num.tryParse(
                            _targetGpaController.text,
                          );
                          final user = _cubit.state.user.maybeMap(
                            orElse: () => null,
                            data: (s) => s.data,
                          );
                          final detail = user?.detail?.copyWith(
                            targetGPA: targetGpa ?? 0,
                            mainGoals: selectedMainGoals,
                            desiredAIStyles: selectedDesiredAi,
                          );
                          if (detail != null) {
                            _cubit.updateUserDetail(detail);
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
