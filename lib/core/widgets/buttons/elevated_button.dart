import 'package:flutter/material.dart';
import '../../style/repo.dart';

class AppElevatedButton extends StatelessWidget {
   const AppElevatedButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.isOutlined = false,
  });

  final VoidCallback? onPressed;
  final String label;
  final bool isOutlined;

  @override
  Widget build(BuildContext context) {
    if (isOutlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: StyleRepo.primary,
          side:  BorderSide(color: StyleRepo.primary),
        ),
        child: Text(label),
      );
    }
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: StyleRepo.primary,
        foregroundColor: StyleRepo.white,
      ),
      child: Text(label),
    );
  }
}
