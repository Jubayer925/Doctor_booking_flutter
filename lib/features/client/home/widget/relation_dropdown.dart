
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets_helper/app_colors.dart';



class RelationDropdownField extends StatefulWidget {
  final TextEditingController controller;
  final double height;
  final double radius;
  final Color? borderColor;
  final Color? fieldColor;

  const RelationDropdownField({
    super.key,
    required this.controller,
    this.height = 45,
    this.radius = 12,
    this.borderColor,
    this.fieldColor,
  });

  @override
  State<RelationDropdownField> createState() => _RelationDropdownFieldState();
}

class _RelationDropdownFieldState extends State<RelationDropdownField> {
  final List<String> relations = [
    "Father",
    "Mother",
    "Sibling",
    "Son",
    "Daughter",
  ];

  void _showRelationPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white, // White background as requested
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: relations.length,
            separatorBuilder: (_, __) => Divider(height: 0.3),
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(
                  relations[index],
                  style: TextStyle(fontSize: 16.sp, color: Colors.black),
                ),
                  onTap: () {
                    setState(() {
                      widget.controller.text = relations[index];
                    });
                    Navigator.pop(context);
                  }
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showRelationPicker,
      child: Container(
        height: widget.height,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: widget.fieldColor ?? Colors.white,
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(
            color: widget.borderColor ?? const Color(0xffebebeb),
            width: 1,
          ),
        ),
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.controller.text.isEmpty
                  ? "Relationship"
                  : widget.controller.text,
              style: TextStyle(
                color: widget.controller.text.isEmpty
                    ? AppColor.c979797
                    : AppColor.blackColor,
                fontSize: 14.sp,
              ),
            ),
            Icon(Icons.keyboard_arrow_down, color: AppColor.c979797),
          ],
        ),
      ),
    );
  }
}
