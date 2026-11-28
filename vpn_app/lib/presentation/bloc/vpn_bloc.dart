import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/vpn_server.dart';
import '../../data/repositories/server_repository.dart';

part 'vpn_event.dart';
part 'vpn_state.dart';

/// Giao diện xem trước: chưa khởi tạo tunnel và không giả lập kết nối VPN.
class VpnBloc extends Bloc<VpnEvent, VpnState> {
  VpnBloc({required ServerRepository servers})
      : super(VpnState.initial(servers.getServers())) {
    on<VpnStarted>((event, emit) {});
    on<ServerSelected>((event, emit) {
      emit(state.copyWith(selected: event.server, clearError: true));
    });
    on<ConnectionToggled>((event, emit) {
      emit(state.copyWith(
        error: 'Đây là bản xem trước giao diện. Chức năng VPN chưa được cấu hình.',
      ));
    });
    on<PingsRefreshed>((event, emit) {
      emit(state.copyWith(
        error: 'Đo ping sẽ khả dụng khi cấu hình máy chủ VPN thật.',
      ));
    });
  }
}
