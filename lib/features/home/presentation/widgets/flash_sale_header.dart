
import 'package:flutter/material.dart';

class FlashSaleHeader extends StatelessWidget {
  const FlashSaleHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 🔥 Left title
        const Text(
          'Flash Sale',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),

        // ⏰ Timer
        Row(
          children: [
            Icon(
              Icons.timer_outlined,
              color: const Color(0xFF2563EB),
              size: 22,
            ),
            const SizedBox(width: 8),
            _buildTimeBox('00'),
            const SizedBox(width: 4),
            _buildTimeBox('36'),
            const SizedBox(width: 4),
            _buildTimeBox('58'),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeBox(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2F2), // light pinkish background
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        value,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
    );
  }
}
