import 'package:formulario/presentation/auth/auth.dart';
 
import 'package:go_router/go_router.dart ';
import 'package:formulario/presentation/user/user_screen.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
final storage=FlutterSecureStorage();
final AppRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) async {
    final token = await storage.read(key: 'token');
    final isLoggingIn = state.matchedLocation == '/';
    if (token == null ) {
      return isLoggingIn ? null : '/';
    }
    if (token.isNotEmpty && isLoggingIn) {
      return '/user';
    }
    return null;
  },
  routes: [
    GoRoute(
       path: '/',
       
      name: 'auth',
      builder: (context, state) => Auth()

    ),
    GoRoute(
      path: '/user',
      name: 'user',
      builder: (context, state) => UserScreen()
    )
  ]
);