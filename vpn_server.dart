import 'package:equatable/equatable.dart';

class VpnServer extends Equatable {
  const VpnServer({
    required this.id,
    required this.country,
    required this.city,
    required this.flag,
    required this.host,
    required this.port,
    required this.serverPublicKey,
    required this.clientAddress,
    this.dns = '1.1.1.1, 1.0.0.1',
    this.pingPort = 443,
  });

  final String id;
  final String country;
  final String city;
  final String flag; // emoji cờ
  final String host;
  final int port; // cổng UDP WireGuard
  final String serverPublicKey;
  final String clientAddress; // ví dụ 10.8.0.2/32
  final String dns;

  /// Cổng TCP dùng để đo độ trễ (WireGuard là UDP nên đo bằng TCP handshake).
  final int pingPort;

  String get endpoint => '$host:$port';

  /// Tạo nội dung wg-quick config.
  String toWgQuickConfig(String clientPrivateKey) => '''
[Interface]
PrivateKey = $clientPrivateKey
Address = $clientAddress
DNS = $dns

[Peer]
PublicKey = $serverPublicKey
AllowedIPs = 0.0.0.0/0, ::/0
Endpoint = $endpoint
PersistentKeepalive = 25
''';

  @override
  List<Object?> get props => [id];
}
