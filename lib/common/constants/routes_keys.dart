class RouteKeys {
  final String splashScreen = '/';
  final String onboarding =
      '/onboarding'; // /?page=int -> ex: ?page=1 -> var paramsOnboardingPage
  final String main =
      '/main'; // ?tab=MainVars -> ex: ?tab=MainVars.home -> var paramsMainTabs
  final String notifications =
      '/notifications'; // q = search -> string; range_date_type -> day|week|month

  final String announceDetails = '/announcement/:id';

  final String pdfPreview = '/pdf-preview';

  final String overtime = '/overtime';
  final String overtimeNew = '/overtime/new';
  final String overtimeDetails = '/overtime/:id';
  final String overtimeEdit = '/overtime/:id/edit';
  final String overtimeApprovalDetails = '/overtime/:id/approval';

  final String forgotAttendMenu = '/forgot-attend-menu';

  final String forgotAttend = '/forgot-attendance';
  final String forgotAttendNew = '/forgot-attendance/new';
  final String forgotAttendDetails = '/forgot-attendance/:id';
  final String forgotAttendEdit = '/forgot-attendance/:id/edit';
  final String forgotAttendApprovalDetails = '/forgot-attendance/:id/approval';

  final String forgotOvertime = '/forgot-attendance-overtime';
  final String forgotOvertimeNew = '/forgot-attendance-overtime/new';
  final String forgotOvertimeDetails = '/forgot-attendance-overtime/:id';
  final String forgotOvertimeEdit = '/forgot-attendance-overtime/:id/edit';
  final String forgotOvertimeApprovalDetails = '/forgot-attendance-overtime/:id/approval';
  
  final String dispensation = '/dispensation';
  final String dispensationEdit = '/dispensation/:id/edit';
  final String dispensationNew = '/dispensation/new';
  final String dispensationDetails = '/dispensation/:id';
  final String dispensationApprovalDetails = '/dispensation/:id/approval';

  final String shiftSwitch = '/shift-switch';
  final String shiftSwitchEdit = '/shift-switch/:id/edit';
  final String shiftSwitchNew = '/shift-switch/new';
  final String shiftSwitchDetails = '/shift-switch/:id';
  final String shiftSwitchApprovalDetails = '/shift-switch/:id/approval';

  final String leave = '/leave';
  final String leaveNew = '/leave/new';
  final String leaveDetails = '/leave/:id';
  final String leaveEdit = '/leave/:id/edit';
  final String leaveApprovalDetails = '/leave/:id/approval';

  final String profilePreview = '/profile/preview';
  final String profileEdit = '/profile/edit';

  final String medicalReportPreview = '/medicalReport/preview';
  final String medicalReportEdit = '/medicalReport/edit';

  final String tShiftSwitch = '/shift-switch';
  final String tShiftSwitchAccept = '/shift-switch/accept';
  // final String tShiftSwitchAcceptConfirm = '/shift-switch/accept/:id';

  final String tShiftSwitchReq = '/shift-switch-req';
  final String tShiftSwitchReqDetail = '/shift-switch-req/detail';

  final String tLeaveReq = '/leave-req';
  final String tLeaveReqDetail = '/leave-req/detail';
  final String tLeaveReqDetailId = '/leave-req/detail/:id';

  final String tPermission = '/permission';
  final String tPermissionAssign = '/permission/assign';
  final String tPermissionAssignConfirm = '/permission/assign/:id';

  final String tShiftSwitchApproval = '/shift-switch-approval';

  final String tLeaveApproval = '/leave-approval';

  final String rFcm = '/fcm-redirect';

  // ERROR SCREENS
  final String error = '/error';
  final String errorNoInternet = '/error/no-internet';
  final String errorServerNoReacted = '/error/server-no-reacted';
  final String errorMaintainance = '/error/mantainance';
  final String errorComingSoon = '/error/coming-soon';
  final String errorNotFound = '/error/not-found';

  // AUTH SCREENS
  final String auth = '/auth';
  final String authLogin = '/auth/login';
  final String authOtp = '/auth/otp';
  final String authForgotPassword = '/auth/forgot-password';

  final String authTnC = '/auth/tnc';

  // ACTIVITY LOG
  final String activityLog = '/activity-log';
}
