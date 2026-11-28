import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app_theme.dart';
import 'data/repositories/server_repository.dart';
import 'presentation/bloc/vpn_bloc.dart';
import 'presentation/pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VpnApp());
}

class VpnApp extends StatelessWidget {
  const VpnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure VPN',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: BlocProvider(
        create: (_) => VpnBloc(servers: ServerRepository())..add(const VpnStarted()),
        child: const HomePage(),
      ),
    );
  }
}
