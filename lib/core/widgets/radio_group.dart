import 'package:flutter/material.dart';

class CustomRadioGroup<T> extends InheritedWidget {
  final T value;
  final ValueChanged<T> onChanged;

  const CustomRadioGroup({
    super.key,
    required this.value,
    required this.onChanged,
    required Widget child,
  }) : super(child: child);

  static CustomRadioGroup<T>? of<T>(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CustomRadioGroup<T>>();
  }

  @override
  bool updateShouldNotify(CustomRadioGroup<T> oldWidget) {
    return value != oldWidget.value;
  }
}

class RadioItem<T> extends StatelessWidget {
  final T value;
  final Widget title;

  const RadioItem({
    super.key,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final group = CustomRadioGroup.of<T>(context);
    
    return InkWell(
      onTap: () {
        if (group != null) {
          group.onChanged(value);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: group?.value == value 
                      ? Theme.of(context).primaryColor 
                      : Colors.grey,
                  width: 2,
                ),
              ),
              child: group?.value == value
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 16),
            title,
          ],
        ),
      ),
    );
  }
}
