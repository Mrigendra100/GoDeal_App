import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final String status; // pending, accepted, declined
  final bool isSmall;

  const StatusBadge({super.key, required this.status, this.isSmall = false});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor = Colors.white;
    String displayText;

    switch (status.toLowerCase()) {
      case 'pending':
        backgroundColor = AppTheme.pendingOrange;
        displayText = 'Pending';
        break;
      case 'accepted':
        backgroundColor = AppTheme.acceptedGreen;
        displayText = 'Accepted';
        break;
      case 'rejected':
      case 'declined':
        backgroundColor = AppTheme.declinedRed;
        displayText = 'Declined';
        break;
      case 'active':
        backgroundColor = AppTheme.acceptedGreen;
        displayText = 'Active';
        break;
      case 'sold':
        backgroundColor = Colors.grey;
        displayText = 'Sold';
        break;
      case 'expired':
        backgroundColor = Colors.grey;
        displayText = 'Expired';
        break;
      default:
        backgroundColor = Colors.grey;
        displayText = status;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 8 : 12,
        vertical: isSmall ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        displayText,
        style: TextStyle(
          color: textColor,
          fontSize: isSmall ? 11 : 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
