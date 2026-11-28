import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../data/models/vpn_server.dart';

class ServerTile extends StatelessWidget {
  const ServerTile({
    super.key,
    required this.server,
    required this.selected,
    required this.measured,
    required this.pinging,
    required this.pingMs,
    required this.onTap,
  });

  final VpnServer server;
  final bool selected;
  final bool measured; // đã có kết quả đo (kể cả timeout)
  final bool pinging;
  final int? pingMs;
  final VoidCallback onTap;

  Color get _pingColor {
    final p = pingMs;
    if (p == null) return AppColors.danger;
    if (p < 80) return AppColors.accent;
    if (p < 150) return AppColors.warning;
    return AppColors.danger;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Text(server.flag, style: const TextStyle(fontSize: 30)),
      title: Text(server.country,
          style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(server.city,
          style: const TextStyle(color: AppColors.muted)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pinging && !measured)
            const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2))
          else if (measured)
            Text(
              pingMs == null ? 'timeout' : '$pingMs ms',
              style: TextStyle(color: _pingColor, fontWeight: FontWeight.w600),
            ),
          const SizedBox(width: 10),
          Icon(
            selected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: selected ? AppColors.accent : AppColors.muted,
          ),
        ],
      ),
    );
  }
}
