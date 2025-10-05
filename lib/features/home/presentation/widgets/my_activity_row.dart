// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shoppe/core/theming/app_colors.dart';

class MyActivityRow extends StatelessWidget {
  const MyActivityRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 👤 Profile + Button
        Row(
          children: [
            _buildAvatar(),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text(
                "My Activity",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),

        // ⚙️ Right-side icons
        Row(
          children: [
            _buildImageIcon('assets/images/Icon.png'), // 👈 image-based icon
            const SizedBox(width: 10),
            _buildIcon(Icons.list, showBadge: true), // middle icon with dot
            const SizedBox(width: 10),
            _buildIcon(Icons.settings), // right icon
          ],
        ),
      ],
    );
  }

  // 🟣 Profile image (circle inside circle)
  Widget _buildAvatar() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const CircleAvatar(
        radius: 22,
        backgroundImage: AssetImage(
          'assets/images/avatar.png',
        ), // replace with API image
      ),
    );
  }

  // 🖼 Custom icon widget for image-based icons
  Widget _buildImageIcon(String path) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Image.asset(
          path,
          width: 22,
          height: 22,
          color: AppColors.primaryColor, // make it match blue icon color
        ),
      ),
    );
  }

  // 🔘 Reusable icon widget with optional badge
  Widget _buildIcon(IconData icon, {bool showBadge = false}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8), // light gray background
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: AppColors.primaryColor, size: 22),
        ),

        // 🔵 blue badge
        if (showBadge)
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}
