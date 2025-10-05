import 'package:flutter/material.dart';
import 'package:shoppe/core/theming/app_colors.dart';

class MyOrdersRow extends StatelessWidget {
  const MyOrdersRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildOrderButton("To Pay"),
        _buildOrderButton("To Receive", showDot: true),
        _buildOrderButton("To Review"),
      ],
    );
  }

  Widget _buildOrderButton(String label, {bool showDot = false}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.secondaryColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.primaryColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // 🟢 Green dot indicator
        if (showDot)
          Positioned(
            top: -3,
            right: -5,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}
