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
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_checkbox_list.dart';

@RoutePage()
class StudyPreferencesPage extends StatefulWidget {
  const StudyPreferencesPage({super.key});

  @override
  State<StudyPreferencesPage> createState() => _StudyPreferencesPageState();
}

class _StudyPreferencesPageState extends State<StudyPreferencesPage> {
  final _formKey = GlobalKey<FormState>();
  Map<String, bool> _studySchedule = DbHelper.generateStudySessions()
      .map((e) => e)
      .fold<Map<String, bool>>(
    {},
        (previousValue, element) {
      previousValue[element] = false;
      return previousValue;
    },
  );
  Map<String, bool> _studyDuration = DbHelper.generateStudyTimes()
      .map((e) => e)
      .fold<Map<String, bool>>(
    {},
        (previousValue, element) {
      previousValue[element] = false;
      return previousValue;
    },
  );
  Map<String, bool> _studyStyle = DbHelper.generateStudyStyles()
      .map((e) => e)
      .fold<Map<String, bool>>(
    {},
        (previousValue, element) {
      previousValue[element] = false;
      return previousValue;
    },
  );
  Map<String, bool> _procrastinateOften = {
    OftenProcrastinate.yes.label: false,
    OftenProcrastinate.sometimes.label: false,
    OftenProcrastinate.no.label: false,
  };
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
        if (detail != null) {
          for (final session in detail.usualStudySession) {
            if (_studySchedule.containsKey(session)) {
              _studySchedule[session] = true;
            }
          }
          for (final duration in detail.usualStudyTime) {
            if (_studyDuration.containsKey(duration)) {
              _studyDuration[duration] = true;
            }
          }
          for (final style in detail.preferredStudyStyles) {
            if (_studyStyle.containsKey(style)) {
              _studyStyle[style] = true;
            }
          }
          for (final style in detail.oftenProcrastinate) {
            if (_procrastinateOften.containsKey(style)) {
              _procrastinateOften[style] = true;
            }
          }
        }
        debugPrint('Study Schedule: $_studySchedule');
        debugPrint('Study Duration: $_studyDuration');
        debugPrint('Study Style: $_studyStyle');
        debugPrint('Procrastinate Often: $_procrastinateOften');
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
            Navigator.of(context).pop(context.l10n.studyHabitsUpdated);
          },
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.studyHabits),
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
                  CustomAttachmentField(
                    label: context.l10n.importClassSchedule,
                    message: context.l10n.importClassScheduleMessage,
                  ),
                  CustomCheckboxList(
                    key: UniqueKey(),
                    title: context.l10n.whenDoYouUsuallyStudy,
                    options: _studySchedule,
                    onChanged: (options) {
                      setState(() {
                        _studySchedule = options;
                      });
                    },
                  ),
                  CustomCheckboxList(
                    key: UniqueKey(),
                    title: context.l10n.howLongDoYouUsuallyStudyInADay,
                    options: _studyDuration,
                    onChanged: (options) {
                      setState(() {
                        _studyDuration = options;
                      });
                    },
                  ),
                  CustomCheckboxList(
                    key: UniqueKey(),
                    title: context.l10n.youPreferYourStudyStyleToBe,
                    options: _studyStyle,
                    onChanged: (options) {
                      setState(() {
                        _studyStyle = options;
                      });
                    },
                  ),
                  CustomCheckboxList(
                    key: UniqueKey(),
                    title: context.l10n.doYouOftenProcrastinateOnAssignments,
                    options: _procrastinateOften,
                    onChanged: (options) {
                      setState(() {
                        _procrastinateOften = options;
                      });
                    },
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
                          // validate studySessions, studyDuration, studyStyle, procrastinateOften
                          if (!_studySchedule.containsValue(true) ||
                              !_studyDuration.containsValue(true) ||
                              !_studyStyle.containsValue(true) ||
                              !_procrastinateOften.containsValue(true)) {
                            context.showSnackBar(
                              message: context.l10n.fillAllRequiredFields,
                              isSuccess: false,
                            );
                            return;
                          }
                          final user = _cubit.state.user.maybeMap(
                            orElse: () => null,
                            data: (s) => s.data,
                          );
                          final detail = user?.detail?.copyWith(
                            usualStudySession: _studySchedule.entries
                                .where((element) => element.value)
                                .map((e) => e.key)
                                .toList(),
                            usualStudyTime: _studyDuration.entries
                                .where((element) => element.value)
                                .map((e) => e.key)
                                .toList(),
                            preferredStudyStyles: _studyStyle.entries
                                .where((element) => element.value)
                                .map((e) => e.key)
                                .toList(),
                            oftenProcrastinate: _procrastinateOften.entries
                                .where((element) => element.value)
                                .map((e) => e.key)
                                .toList(),
                          );
                          _cubit.updateUserDetail(detail!);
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
