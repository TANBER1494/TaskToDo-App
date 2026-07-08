import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class DrawerHeaderWidget extends StatelessWidget {
  const DrawerHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primaryDark, 
          ],
        ),
      ),
      child: const Stack(
        children: [
          _BackgroundDecoration(),
          _HeaderContent(),
        ],
      ),
    );
  }
}

class _BackgroundDecoration extends StatelessWidget {
  const _BackgroundDecoration();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -45,
          right: -45,
          child: Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.05),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          bottom: -35,
          left: -35,
          child: Container(
            width: 95,
            height: 95,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.04),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderContent extends StatelessWidget {
  const _HeaderContent();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(24, 28, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacer(),
          _AppLogo(),
          SizedBox(height: 18),
          Text(
            "Tasks",
            style: TextStyle(
              color: Colors.white, 
              fontSize: 28,
              fontWeight: FontWeight.w700,
              letterSpacing: .4,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "by Moneeb Sadeq", 
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _AppLogo extends StatelessWidget {
  const _AppLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.12),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white24,
          width: 1.5,
        ),
      ),
      child: const Icon(
        Icons.check_circle_outline_rounded,
        color: Colors.white,
        size: 40,
      ),
    );
  }
}