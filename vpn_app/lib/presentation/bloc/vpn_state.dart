part of 'vpn_bloc.dart';

enum VpnStatus { disconnected, connecting, connected, disconnecting }

class VpnState extends Equatable {
  const VpnState({
    required this.servers,
    required this.selected,
    this.status = VpnStatus.disconnected,
    this.pings = const {},
    this.pinging = false,
    this.publicIp,
    this.ipLoading = false,
    this.error,
  });

  factory VpnState.initial(List<VpnServer> servers) =>
      VpnState(servers: servers, selected: servers.first);

  final List<VpnServer> servers;
  final VpnServer selected;
  final VpnStatus status;
  final Map<String, int?> pings;
  final bool pinging;
  final String? publicIp;
  final bool ipLoading;
  final String? error;

  bool get isActive => false;

  VpnState copyWith({
    VpnServer? selected,
    VpnStatus? status,
    Map<String, int?>? pings,
    bool? pinging,
    String? publicIp,
    bool clearIp = false,
    bool? ipLoading,
    String? error,
    bool clearError = false,
  }) => VpnState(
        servers: servers,
        selected: selected ?? this.selected,
        status: status ?? this.status,
        pings: pings ?? this.pings,
        pinging: pinging ?? this.pinging,
        publicIp: clearIp ? null : (publicIp ?? this.publicIp),
        ipLoading: ipLoading ?? this.ipLoading,
        error: clearError ? null : (error ?? this.error),
      );

  @override
  List<Object?> get props =>
      [servers, selected, status, pings, pinging, publicIp, ipLoading, error];
}
