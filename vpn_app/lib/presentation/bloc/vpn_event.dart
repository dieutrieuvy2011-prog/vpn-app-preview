part of 'vpn_bloc.dart';

sealed class VpnEvent {
  const VpnEvent();
}

class VpnStarted extends VpnEvent {
  const VpnStarted();
}

class ServerSelected extends VpnEvent {
  const ServerSelected(this.server);
  final VpnServer server;
}

class ConnectionToggled extends VpnEvent {
  const ConnectionToggled();
}

class PingsRefreshed extends VpnEvent {
  const PingsRefreshed();
}
