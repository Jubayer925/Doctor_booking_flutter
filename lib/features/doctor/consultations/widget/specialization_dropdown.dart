import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecializationDropdown extends StatefulWidget {
  final List<String> items;
  final String? hint;
  final ValueChanged<String> onChanged;

  const SpecializationDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.hint
  });

  @override
  State<SpecializationDropdown> createState() => _SpecializationDropdownState();
}

class _SpecializationDropdownState extends State<SpecializationDropdown> {
  String? selectedItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedItem,
          hint:  Text(widget.hint?? 'Select Specialization'),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFFE0E0E0),
            size: 24,
          ),
          isExpanded: true,
          onChanged: (value) {
            setState(() {
              selectedItem = value!;
              widget.onChanged(value);
            });
          },
          items: widget.items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
        ),
      ),
    );
  }
}
