import 'package:crafty_bay/app/app_colors.dart';
import 'package:crafty_bay/app/extensions/utils_extension.dart';
import 'package:flutter/material.dart';

class IncrementDecrementButton extends StatefulWidget {
  const IncrementDecrementButton({
    super.key,
    required this.onChange,
    this.width = 100,
    this.maxCount = 20,
  });

  final double width;
  final Function(int) onChange;
  final int maxCount;

  @override
  State<IncrementDecrementButton> createState() =>
      _IncrementDecrementButtonState();
}

class _IncrementDecrementButtonState extends State<IncrementDecrementButton> {
  int _count = 1;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          _buildButton(Icons.remove, () {
            if (_count > 1) {
              _count--;
              setState(() {});
              widget.onChange(_count);
            }
          }),
          Text('$_count', style: context.textTheme.titleLarge),
          _buildButton(Icons.add, () {
            if (_count < widget.maxCount) {
            _count++;
            setState(() {});
            widget.onChange(_count);
            }
          }),
        ],
      ),
    );
  }

  Widget _buildButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.themeColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}
