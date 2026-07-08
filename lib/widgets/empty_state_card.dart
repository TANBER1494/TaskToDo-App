import 'package:flutter/material.dart';

class EmptyStateCard extends StatelessWidget {
  const EmptyStateCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: 215,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color, 
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05), 
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// Illustration
          Opacity(
            opacity: isDark ? 0.1 : 0.05, 
            child: Image.asset(
              "assets/empty_state.png",
              width: 210,
              fit: BoxFit.contain,
            ),
          ),

          /// Foreground
          const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SuccessIcon(),
              SizedBox(height: 18),
              Text(
                "Nothing to do",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SuccessIcon extends StatelessWidget {
  const _SuccessIcon();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: theme.primaryColor.withOpacity(0.1),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.5),
          width: 3,
        ),
      ),
      child: Icon(
        Icons.check,
        color: theme.primaryColor,
        size: 42,
      ),
    );
  }
}