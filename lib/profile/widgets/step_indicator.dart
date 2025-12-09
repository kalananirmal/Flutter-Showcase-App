import 'package:flutter/material.dart';

class StepIndicatorWidget extends StatelessWidget {
  const StepIndicatorWidget({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.width,
    this.showNumbers = true,
  });

  final int currentStep;
  final int totalSteps;
  final double? width;
  final bool showNumbers;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        totalSteps,
        (index) {
          return Row(
            children: [
              if (index != 0) ...[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 2,
                  width: width ?? MediaQuery.of(context).size.width * 0.1,
                  color: index < currentStep
                      ? Theme.of(context).colorScheme.secondary
                      : index == currentStep
                          ? Theme.of(context).colorScheme.secondary
                          : Theme.of(context)
                              .colorScheme
                              .onPrimary
                              .withOpacity(0.25),
                ),
              ],
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: index < currentStep
                      ? Theme.of(context).colorScheme.secondary
                      : index == currentStep
                          ? Theme.of(context).colorScheme.secondary
                          : Theme.of(context).colorScheme.onSecondary,
                  border: Border.all(
                    color: index == currentStep
                        ? Colors.transparent
                        : Theme.of(context)
                            .colorScheme
                            .onPrimary
                            .withOpacity(0.25),
                    width: index < currentStep ? 0 : 1,
                  ),
                ),
                child: Center(
                  child: index < currentStep
                      ? const Icon(Icons.done)
                      : Text(
                          (index + 1).toString(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
