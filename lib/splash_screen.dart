import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _decide();
  }

  Future<void> _decide() async {
    final token = await getIt<TokenService>().getToken();
    if (!mounted) return;
    context.go(token != null ? AppRoutes.home : AppRoutes.signIn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator.adaptive()));
  }
}
