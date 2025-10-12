import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class CustomTitledStepCounter extends StatelessWidget {
  const CustomTitledStepCounter({
    super.key,
    required this.steps,
    required this.completedStep,
  });

  final List<StepItem> steps;
  final int completedStep;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        steps.length * 2 - 1,
            (index) {
          if (index.isEven) {
            final stepIndex = index ~/ 2;
            final step = steps[stepIndex];
            final isCompleted = stepIndex < completedStep;
            final isCurrent = stepIndex == completedStep;

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: index == 2 ? 12 : 0),
              child: _StepIndicator(
                step: step,
                stepNumber: stepIndex + 1,
                isCompleted: isCompleted,
                isCurrent: isCurrent,
              ),
            );
          } else {
            final stepIndex = index ~/ 2;
            final isCompleted = stepIndex < completedStep;

            return Expanded(
              child: _DottedLine(
                isCompleted: isCompleted,
              ),
            );
          }
        },
      ),
    );
  }}

class StepItem {
  final String title;

  StepItem({required this.title});
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({
    required this.step,
    required this.stepNumber,
    required this.isCompleted,
    required this.isCurrent,
  });

  final StepItem step;
  final int stepNumber;
  final bool isCompleted;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final color = isCompleted || isCurrent
        ? ColorValues.primary50
        : ColorValues.base50;

    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isCompleted ? ColorValues.primary50 : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: color,
              width: 2,
            ),
          ),
          child: Center(
            child: isCompleted
                ? const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 20,
            )
                : Text(
              '$stepNumber',
              style: context.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          step.title,
          textAlign: TextAlign.center,
          style: context.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _DottedLine extends StatelessWidget {
  const _DottedLine({required this.isCompleted});

  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          4,
              (index) => Expanded(
                child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            width: 8, // Fixed width for each dot
                            height: 2,
                            decoration: BoxDecoration(
                color: isCompleted
                    ? ColorValues.primary50
                    : ColorValues.base50,
                borderRadius: BorderRadius.circular(1),
                            ),
                          ),
              ),
        ),
      ),
    );
  }
}