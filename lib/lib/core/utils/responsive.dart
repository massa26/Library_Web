import 'package:material_ui/material_ui.dart';

/// Central place for the screen-size breakpoints used across the app.
class Responsive {
  Responsive._();

  /// Below this width the app switches to its compact (phone) layouts.
  static const double compactBreakpoint = 600;

  /// Very small phones (320-359 px wide) get slightly tighter paddings.
  static const double tinyBreakpoint = 360;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compactBreakpoint;

  static bool isTiny(BuildContext context) =>
      MediaQuery.sizeOf(context).width < tinyBreakpoint;
}
