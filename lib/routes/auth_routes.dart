import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/modules/auth/screens/forgot_password/forgot_password_screen.dart';
import 'package:trustmedis_careezy/modules/auth/screens/login/login_screen.dart';
import 'package:trustmedis_careezy/modules/auth/screens/otp/otp_screen.dart';
import 'package:trustmedis_careezy/modules/auth/tnc/tnc_screen.dart';

class AuthRoutes {
  final RouteKeys keys = RouteKeys();

  List<GetPage> init() => [
        GetPage(
          name: keys.authLogin,
          page: () => const LoginScreen(),
        ),
        GetPage(
          name: keys.authOtp,
          page: () => const OtpScreen(),
        ),
        GetPage(
          name: keys.authForgotPassword,
          page: () => const ForgotPasswordScreen(),
        ),
        GetPage(
          name: keys.authTnC,
          page: () => const TnCScreen(),
        ),
      ];
}
