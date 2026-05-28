import 'package:go_router/go_router.dart';
import 'package:noire/data/model/winedata.dart';
import 'package:noire/features/pages/cart_page.dart';
import 'package:noire/features/pages/homepage.dart';
import 'package:noire/features/pages/onboard.dart';

class AppRoute {
  static final GoRouter approuter = GoRouter(
    initialLocation: '/onboard',
    routes: [
      GoRoute(
        path: '/cart',
        builder: (context, state) {
          final item = state.extra as Winedata;
          return CartPage(x: item);
        },
      ),
      GoRoute(path: '/home', builder: (context, state) => const Homepage()),
      GoRoute(path: '/onboard', builder: (context, state) => const Onboard()),
    ],
  );
}
