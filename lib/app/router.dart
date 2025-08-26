import 'package:go_router/go_router.dart';
import '../features/home/home_screen.dart';
import '../features/check/check_screen.dart';
import '../features/account/account_screen.dart';
import '../features/verdicts/verdicts_screen.dart';
import '../features/verdicts/verdict_detail_screen.dart';
import '../features/payment/payment_screen.dart';
import '../features/payment/payment_success_screen.dart';
import '../features/payment/payment_error_screen.dart';
import '../features/legal/license_screen.dart';
import '../features/legal/privacy_screen.dart';

GoRouter buildRouter() {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (_, __) => const HomeScreen(),
      ),
      GoRoute(
        path: '/check',
        name: 'check',
        builder: (_, state) => CheckScreen(
          initialBrand: state.uri.queryParameters['brand'],
        ),
      ),
      GoRoute(
        path: '/account',
        name: 'account',
        builder: (_, __) => const AccountScreen(),
      ),
      GoRoute(
        path: '/verdicts',
        name: 'verdicts',
        builder: (_, __) => const VerdictsScreen(),
      ),
      GoRoute(
        path: '/verdict/:code',
        name: 'verdict-detail',
        builder: (_, state) => VerdictDetailScreen(
          code: state.pathParameters['code']!,
        ),
      ),
      GoRoute(
        path: '/payment',
        name: 'payment',
        builder: (_, __) => const PaymentScreen(),
      ),
      GoRoute(
        path: '/payment/success',
        name: 'payment-success',
        builder: (_, __) => const PaymentSuccessScreen(),
      ),
      GoRoute(
        path: '/payment/error',
        name: 'payment-error',
        builder: (_, __) => const PaymentErrorScreen(),
      ),
      GoRoute(
        path: '/license',
        name: 'license',
        builder: (_, __) => const LicenseScreen(),
      ),
      GoRoute(
        path: '/privacy',
        name: 'privacy',
        builder: (_, __) => const PrivacyScreen(),
      ),
    ],
  );
}
