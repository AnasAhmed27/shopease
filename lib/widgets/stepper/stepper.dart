import 'package:flutter/material.dart';

class CustomStepper extends StatelessWidget {
  final int currentStep;
  final List<CustomStep> steps;
  final Axis direction;
  final Function(int) onStepTapped;

  const CustomStepper({
    Key? key,
    required this.currentStep,
    required this.steps,
    this.direction = Axis.vertical,
    required this.onStepTapped,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return direction == Axis.vertical
        ? Column(
            children: _buildSteps(),
          )
        : Row(
            children: _buildSteps(),
          );
  }

  List<Widget> _buildSteps() {
    return List.generate(steps.length, (index) {
      return InkWell(
        onTap: () => onStepTapped(index),
        child: direction == Axis.vertical
            ? Row(
                children: [
                  Column(
                    children: [
                      _buildCircle(index),
                      if (index != steps.length - 1) _buildLine(),
                    ],
                  ),
                  const SizedBox(width: 8),
                  steps[index].title,
                ],
              )
            : Column(
                children: [
                  _buildCircle(index),
                  const SizedBox(height: 8),
                  steps[index].title,
                ],
              ),
      );
    });
  }

  Widget _buildCircle(int index) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: index == currentStep ? Colors.blue : Colors.grey,
      ),
      child: Center(
        child: Text(
          (index + 1).toString(),
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildLine() {
    return Container(
      width: 2,
      height: 40,
      color: Colors.grey,
    );
  }
}

class CustomStep {
  final Widget title;
  final Widget content;

  CustomStep({
    required this.title,
    required this.content,
  });
}
