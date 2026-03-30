import 'package:flutter/material.dart';

class HkCustomButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const HkCustomButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.backgroundColor = Colors.teal,
    this.textColor = Colors.white,
    this.fontSize = 18,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // full width by default
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: padding,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
        ),
        icon: Icon(icon, color: textColor),
        label: Text(
          label,
          style: TextStyle(fontSize: fontSize, color: textColor),
        ),
      ),
    );
  }
}
