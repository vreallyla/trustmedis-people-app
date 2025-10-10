import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/edit/forgot_attend_edit_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend_menu_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/approval_details/forgot_overtime_approval_detail_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/data/forgot_overtime_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/edit/forgot_overtime_edit_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/new/forgot_overtime_new_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/req_details/forgot_overtime_req_detail_screen.dart';
// import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/leave_approval_detail_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/permission_confirm/permission_confirm_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/approval_details/dispensation_approval_detail_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/data/dispensation_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/edit/dispensation_edit_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/new/dispensation_new_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/req_details/dispensation_req_detail_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/approval_details/forgot_attend_approval_detail_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/data/forgot_attend_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/new/forgot_attend_new_screen.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/req_details/forgot_attend_req_detail_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/approval_details/leave_approval_detail_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/leave_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/edit/leave_edit_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/new/leave_new_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/req_details/leave_req_detail_screen.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/approval_details/overtime_approval_detail_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/edit/overtime_edit_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/overtime_request_detail_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/new/overtime_new_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/approval_details/shift_switch_approval_detail_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/shift_switch_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/edit/shift_switch_edit_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/new/shift_switch_new_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/req_details/shift_switch_req_detail_screen.dart';

class TransactionRoutes {
  final RouteKeys keys = RouteKeys();

  List<GetPage> init() => [
        GetPage(
          name: keys.forgotAttendMenu,
          page: () => const ForgotAttendMenuScreen(),
        ),
        GetPage(
          name: keys.forgotAttend,
          page: () => const ForgotAttendScreen(),
        ),
        GetPage(
          name: keys.forgotAttendNew,
          page: () => const ForgotAttendNewScreen(),
        ),
        GetPage(
          name: keys.forgotAttendEdit,
          page: () => const ForgotAttendEditScreen(),
        ),
        GetPage(
          name: keys.forgotAttendDetails,
          page: () => const ForgotAttendReqDetailScreen(),
        ),
        GetPage(
          name: keys.forgotAttendApprovalDetails,
          page: () => const ForgotAttendApprovalDetailScreen(),
        ),
        GetPage(
          name: keys.forgotOvertime,
          page: () => const ForgotOvertimeScreen(),
        ),
        GetPage(
          name: keys.forgotOvertimeNew,
          page: () => const ForgotOvertimeNewScreen(),
        ),
        GetPage(
          name: keys.overtimeEdit,
          page: () => const OvertimeEditScreen(),
        ),
        GetPage(
          name: keys.forgotOvertimeDetails,
          page: () => const ForgotOvertimeReqDetailScreen(),
        ),
        GetPage(
          name: keys.forgotOvertimeEdit,
          page: () => const ForgotOvertimeEditScreen(),
        ),
        GetPage(
          name: keys.forgotOvertimeApprovalDetails,
          page: () => const ForgotOvertimeApprovalDetailScreen(),
        ),
        GetPage(
          name: keys.overtime,
          page: () => const OvertimeScreen(),
        ),
        GetPage(
          name: keys.overtimeNew,
          page: () => const OvertimeNewScreen(),
        ),
        GetPage(
          name: keys.overtimeDetails,
          page: () => const OvertimeReqDetailScreen(),
        ),
        GetPage(
          name: keys.overtimeApprovalDetails,
          page: () => const OvertimeApprovalDetailScreen(),
        ),
        GetPage(
          name: keys.dispensation,
          page: () => const DispensationScreen(),
        ),
        GetPage(
          name: keys.dispensationNew,
          page: () => const DispensationNewScreen(),
        ),
        GetPage(
          name: keys.dispensationDetails,
          page: () => const DispensationReqDetailScreen(),
        ),
        GetPage(
          name: keys.dispensationEdit,
          page: () => const DispensationEditScreen(),
        ),
        GetPage(
          name: keys.dispensationApprovalDetails,
          page: () => const DispensationApprovalDetailScreen(),
        ),
        GetPage(
          name: keys.leave,
          page: () => const LeaveScreen(),
        ),
        GetPage(
          name: keys.leaveNew,
          page: () => const LeaveNewScreen(),
        ),
        GetPage(
          name: keys.leaveEdit,
          page: () => const LeaveEditScreen(),
        ),
        GetPage(
          name: keys.leaveDetails,
          page: () => const LeaveReqDetailScreen(),
        ),
        GetPage(
          name: keys.leaveApprovalDetails,
          page: () => const LeaveApprovalDetailScreen(),
        ),

        GetPage(
          name: keys.tPermissionAssignConfirm,
          page: () => const PermissionConfirmScreen(),
        ),
        GetPage(
          name: keys.tLeaveReqDetailId,
          page: () => const LeaveReqDetailScreen(),
        ),
        // GetPage(
        //   name: keys.tLeaveApproval,
        //   page: () => const LeaveApprovalDetailScreen(),
        // ),

        // START: ACTIVITY LOG
        GetPage(
          name: keys.activityLog,
          page: () => const ActivityLogScreen(),
        ),
        // END: ACTIVITY LOG

        // START: SHIFT SWITCH
        GetPage(
          name: keys.shiftSwitch,
          page: () => const ShiftSwitchScreen(),
        ),
        GetPage(
          name: keys.shiftSwitchEdit,
          page: () => const ShiftSwitchEditScreen(),
        ),
        GetPage(
          name: keys.shiftSwitchNew,
          page: () => const ShiftSwitchNewScreen(),
        ),
        GetPage(
          name: keys.shiftSwitchDetails,
          page: () => const ShiftSwitchReqDetailScreen(),
        ),
        GetPage(
          name: keys.shiftSwitchApprovalDetails,
          page: () => const ShiftSwitchApprovalDetailScreen(),
        ),
        // END: SHIFT SWITCH
      ];
}
