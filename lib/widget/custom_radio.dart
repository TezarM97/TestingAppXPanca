import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomRadio<T> extends StatelessWidget {
  final String label;
  final TextStyle? style;
  final EdgeInsets? padding;
  final T? groupValue;
  final T? value;
  final T? item;
  final Function? onChanged;
  final Widget? labelWidget;
  final int reset;

  const CustomRadio(
      {Key? key,
      required this.label,
      this.style,
      this.padding,
      this.groupValue,
      this.value,
      this.item,
      this.onChanged,
      this.labelWidget,
        this.reset = 0})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (reset == 1 && value == groupValue)
          onChanged!(null);
        else if (value != groupValue) onChanged!(value);
        // onTap(item);
      },
      child: Padding(
        padding: padding!,
        child: Row(
          children: [
            Radio<T>(
              groupValue: groupValue,
              value: value!,
              onChanged: (T? newValue) {
                onChanged!(newValue);
              },
            ),
            Expanded(
              child: Row(
                children: [
                  Text(
                    label,
                    style: style ??
                        TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 14),
                  ),
                  if(labelWidget != null)...[
                    Gap(5),
                    Container(child: labelWidget),
                  ]
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
