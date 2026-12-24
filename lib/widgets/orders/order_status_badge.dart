import 'package:library_web/core/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class OrderStatusBadge extends StatelessWidget {
  final String status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Preparing' => const Color(0xFF98A9BD),
      'Sent' => AppColors.primary,
      'Received' => AppColors.success,
      _ => AppColors.textSecondary,
    };
    return _DotBadge(text: status, color: color);
  }
}

class OrderPaymentBadge extends StatelessWidget {
  final String status;

  const OrderPaymentBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return _DotBadge(
      text: status,
      color: status == 'Paid' ? AppColors.primary : AppColors.warning,
    );
  }
}

class _DotBadge extends StatelessWidget {
  final String text;
  final Color color;

  const _DotBadge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        Text(
          text,
          style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
