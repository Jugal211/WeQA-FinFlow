import 'package:flutter/material.dart';

class RadioGroup<T> extends StatelessWidget {
  final T value;
  final List<T> items;
  final ValueChanged<T> onChanged;
  final Widget Function(T) itemBuilder;

  const RadioGroup({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: items.map((item) => itemBuilder(item)).toList(),
    );
  }
}
