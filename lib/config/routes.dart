import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/registration_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/service_details_screen.dart';
import '../screens/booking_screen.dart';
import '../screens/profile_screen.dart';
import '../models/service_model.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String registration = '/registration';
  static const String dashboard = '/dashboard';
  static const String serviceDetails = '/service-details';
  static const String booking = '/booking';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashScreen());
      case login:
        return _buildRoute(const LoginScreen());
      case registration:
        return _buildRoute(const RegistrationScreen());
      case dashboard:
        return _buildRoute(const DashboardScreen());
      case serviceDetails:
        final service = settings.arguments as ServiceModel;
        return _buildRoute(ServiceDetailsScreen(service: service));
      case booking:
        final service = settings.arguments as ServiceModel;
        return _buildRoute(BookingScreen(service: service));
      case profile:
        return _buildRoute(const ProfileScreen());
      default:
        return _buildRoute(const SplashScreen());
    }
  }

  static PageRouteBuilder _buildRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);
        return SlideTransition(position: offsetAnimation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}