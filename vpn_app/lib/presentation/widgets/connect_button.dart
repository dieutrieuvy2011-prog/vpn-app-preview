import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../bloc/vpn_bloc.dart';

class ConnectButton extends StatelessWidget {
  const ConnectButton({super.key, required this.status, required this.onTap});

  final VpnStatus status;
  final VoidCallback onTap;

  Color get _color => switch (status) {
        VpnStatus.connected => AppColors.accent,
        VpnStatus.disconnected => AppColors.muted,
        _ => AppColors.warning,
      };

  bool get _busy =>
      status == VpnStatus.connecting || status == VpnStatus.disconnecting;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _busy ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        width: 190,
        height: 190,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.card,
          border: Border.all(color: _color, width: 3),
          boxShadow: [
            BoxShadow(
              color: _color.withOpacity(
                  status == VpnStatus.connected ? 0.45 : 0.15),
              blurRadius: 40,
              spreadRadius: 6,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (_busy)
              SizedBox(
                width: 170,
                height: 170,
                child: CircularProgressIndicator(
                    strokeWidth: 3, color: _color),
              ),
            Icon(Icons.power_settings_new_rounded, size: 78, color: _color),
          ],
        ),
      ),
    );
  }
}
