import '../models/vpn_server.dart';

/// Nguồn danh sách server. Hiện là dữ liệu mẫu – thay bằng gọi API của bạn.
class ServerRepository {
  List<VpnServer> getServers() => const [
        VpnServer(
          id: 'sg',
          country: 'Singapore',
          city: 'Singapore',
          flag: '🇸🇬',
          host: 'sg.example.com',
          port: 51820,
          serverPublicKey: 'REPLACE_ME_SG_PUBLIC_KEY=',
          clientAddress: '10.8.0.2/32',
        ),
        VpnServer(
          id: 'jp',
          country: 'Nhật Bản',
          city: 'Tokyo',
          flag: '🇯🇵',
          host: 'jp.example.com',
          port: 51820,
          serverPublicKey: 'REPLACE_ME_JP_PUBLIC_KEY=',
          clientAddress: '10.8.1.2/32',
        ),
        VpnServer(
          id: 'us',
          country: 'Hoa Kỳ',
          city: 'Los Angeles',
          flag: '🇺🇸',
          host: 'us.example.com',
          port: 51820,
          serverPublicKey: 'REPLACE_ME_US_PUBLIC_KEY=',
          clientAddress: '10.8.2.2/32',
        ),
      ];
}
