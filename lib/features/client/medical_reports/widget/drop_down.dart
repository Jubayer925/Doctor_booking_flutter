import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomImageDropdown extends StatefulWidget {
  final List<Map<String, String>> items;

  const CustomImageDropdown({
    super.key,
    required this.items,
  });

  @override
  State<CustomImageDropdown> createState() => _CustomImageDropdownState();
}

class _CustomImageDropdownState extends State<CustomImageDropdown> {
  Map<String, String>? selectedItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Map<String, String>>(
          value: selectedItem,
          hint: Row(
            children: [
              const Text('Select One'),
            ],
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFFE0E0E0),
            size: 24,
          ),
          isExpanded: true,
          onChanged: (value) {
            setState(() {
              selectedItem = value;
            });
          },
          items: widget.items.map((item) {
            return DropdownMenuItem<Map<String, String>>(
              value: item,
              child: Row(
                children: [
                  Image.asset(item['image']!, width: 40.w, height: 40.h),
                  const SizedBox(width: 8),
                  Text(item['name']!),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
