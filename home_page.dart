import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/app_theme.dart';
import '../bloc/vpn_bloc.dart';
import '../widgets/connect_button.dart';
import '../widgets/server_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String _label(VpnStatus s) => switch (s) {
        VpnStatus.connected => 'Đã kết nối',
        VpnStatus.connecting => 'Đang kết nối...',
        VpnStatus.disconnecting => 'Đang ngắt...',
        VpnStatus.disconnected => 'Chưa kết nối',
      };

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VpnBloc, VpnState>(
      listenWhen: (p, c) => p.error != c.error && c.error != null,
      listener: (context, state) => ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(state.error!))),
      builder: (context, state) {
        final bloc = context.read<VpnBloc>();
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 16),
                  child: Text('Secure VPN',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text('BẢN XEM TRƯỚC · VPN CHƯA HOẠT ĐỘNG',
                      style: TextStyle(fontSize: 10, color: AppColors.warning, letterSpacing: 1.1)),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ConnectButton(
                        status: state.status,
                        onTap: () => bloc.add(const ConnectionToggled()),
                      ),
                      const SizedBox(height: 22),
                      Text(_label(state.status),
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      _IpChip(state: state),
                    ],
                  ),
                ),
                _ServerList(state: state),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _IpChip extends StatelessWidget {
  const _IpChip({required this.state});
  final VpnState state;

  @override
  Widget build(BuildContext context) {
    final String text;
    if (state.ipLoading) {
      text = 'Đang lấy địa chỉ IP...';
    } else if (state.publicIp == null) {
      text = 'IP: —';
    } else {
      final where = state.status == VpnStatus.connected
          ? ' · ${state.selected.flag} ${state.selected.city}'
          : '';
      text = 'IP: ${state.publicIp}$where';
    }
    return Text(text, style: const TextStyle(color: AppColors.muted));
  }
}

class _ServerList extends StatelessWidget {
  const _ServerList({required this.state});
  final VpnState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<VpnBloc>();
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
            child: Row(
              children: [
                const Expanded(
                  child: Text('Chọn máy chủ',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
                IconButton(
                  tooltip: 'Đo lại ping',
                  onPressed: state.pinging
                      ? null
                      : () => bloc.add(const PingsRefreshed()),
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
          ),
          for (final s in state.servers)
            ServerTile(
              server: s,
              selected: s == state.selected,
              measured: state.pings.containsKey(s.id),
              pinging: state.pinging,
              pingMs: state.pings[s.id],
              onTap: () => bloc.add(ServerSelected(s)),
            ),
        ],
      ),
    );
  }
}
