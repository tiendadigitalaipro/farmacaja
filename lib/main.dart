import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_shell.dart';
import 'screens/licencia/licencia_screen.dart';
import 'services/analytics_service.dart';
import 'state/cart_controller.dart';
import 'state/clientes_controller.dart';
import 'state/configuracion_controller.dart';
import 'state/license_controller.dart';
import 'state/productos_controller.dart';
import 'state/proveedores_controller.dart';
import 'state/recetas_controller.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AnalyticsService.init();
  runApp(const FarmaCajaApp());
}

class FarmaCajaApp extends StatelessWidget {
  const FarmaCajaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductosController()..cargar()),
        ChangeNotifierProvider(create: (_) => ConfiguracionController()..cargar()),
        ChangeNotifierProvider(create: (_) => CartController()..cargar()),
        ChangeNotifierProvider(create: (_) => ClientesController()..cargar()),
        ChangeNotifierProvider(create: (_) => ProveedoresController()..cargar()),
        ChangeNotifierProvider(create: (_) => RecetasController()..cargar()),
        ChangeNotifierProvider(create: (_) => LicenseController()..cargar()),
      ],
      child: MaterialApp(
        title: 'FarmaCaja',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const LicenseGate(),
      ),
    );
  }
}

class LicenseGate extends StatelessWidget {
  const LicenseGate({super.key});

  @override
  Widget build(BuildContext context) {
    final licencia = context.watch<LicenseController>();

    switch (licencia.estado) {
      case EstadoLicencia.cargando:
        return const Scaffold(backgroundColor: AppColors.background, body: Center(child: CircularProgressIndicator(color: AppColors.teal)));
      case EstadoLicencia.prueba:
      case EstadoLicencia.activa:
        return const HomeShell();
      case EstadoLicencia.bloqueada:
        return const LicenciaScreen();
    }
  }
}
