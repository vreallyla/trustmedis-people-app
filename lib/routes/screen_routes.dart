import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';
import 'package:simfonia_hcis/modules/auth/auth_screen.dart';
import 'package:simfonia_hcis/modules/fcm_redirect/fcm_redirect_screen.dart';
import 'package:simfonia_hcis/modules/main/screens/main_screen.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/medical_report_edit/medical_report_edit.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/medical_report/medical_report_screen.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_screen.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_screen.dart';
import 'package:simfonia_hcis/modules/notification/notification_screen.dart';
import 'package:simfonia_hcis/modules/splash_screen/splash_screen.dart';
import 'package:simfonia_hcis/modules/onboarding/onboarding_screen.dart';
import 'package:simfonia_hcis/routes/error_routes.dart';
import 'package:simfonia_hcis/routes/auth_routes.dart';
import 'package:simfonia_hcis/routes/transaction_routes.dart';

class ScreenRoutes {
  final RouteKeys keys = RouteKeys();

  List<GetPage> init() => [
        ...AuthRoutes().init(),
        ...TransactionRoutes().init(),
        ...ErrorRoutes().init(),
        GetPage(
          name: keys.splashScreen,
          page: () => const SplashScreen(),
        ),
        GetPage(
          name: keys.onboarding,
          page: () => const OnboardingScreen(),
        ),
       
        GetPage(
          name: keys.auth,
          page: () => const AuthScreen(),
        ),
        GetPage(
          name: keys.main,
          page: () => const MainScreen(),
        ),
        GetPage(
          name: keys.notifications,
          page: () => const NotificationScreen(),
        ),
        GetPage(
          name: keys.profilePreview,
          page: () => const ProfileDetailScreen(),
        ),
        GetPage(
          name: keys.profileEdit,
          page: () => const ProfileEditScreen(),
        ),
        GetPage(
          name: keys.medicalReportPreview,
          page: () => const MedicalReportScreen(),
        ),
        GetPage(
          name: keys.medicalReportEdit,
          page: () => const MedicalRecordEditScreen(),
        ),
        GetPage(
          name: keys.rFcm,
          page: () => const FcmScreen(),
        ),
      ];
}
