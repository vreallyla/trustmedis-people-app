import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';
import 'package:trustmedis_careezy/modules/fcm_redirect/models/fcm_redirect_route_model.dart';

class FcmRedirectVars {
  String keyTShiftRep1Detail = 'SHIFT_CHANGE_REQUEST_TO_REPLACEMENT';
  String keyTShiftRep3Detail = 'SHIFT_CHANGE_APPROVE_TO_REPLACEMENT';
  String keyTShiftReqDetail = 'SHIFT_CHANGE_APPROVE_TO_REQUEST';
  String keyTShiftApprovalDetail = 'SHIFT_CHANGE_APPROVE_TO_APPROVAL';

  String getRouteByKey(String key) {
    final refs = {
      keyTShiftRep1Detail:
          FcmRedirectRouteModel(route: RouteKeys().tShiftSwitchAccept, params: {
        'shiftId': 'id',
        'approvalId': 'shiftApprovalId',
      }), // {shiftId,approvalId,status:optional}
      keyTShiftReqDetail: FcmRedirectRouteModel(
          route: RouteKeys().tShiftSwitchReqDetail,
          params: {
            'id': 'id',
          }),
      keyTShiftApprovalDetail: FcmRedirectRouteModel(
          route: RouteKeys().tShiftSwitchApproval,
          params: {
            'shiftId': 'id',
            'approvalId': 'shiftApprovalId',
          })
    };

    final dt = refs[key];
    Map<String, dynamic> params = {};

    // EXCEPT: HASN'T TRANSACTION
    if (dt == null) throw 'notification key not found';

    final checkParamsExists = dt.params.values
        .where((key) => Get.parameters.keys.where((e) => e == key).isEmpty)
        .isNotEmpty;

    Logger().info([dt.params.values, Get.parameters], title: 'compare array');

    // EXCEPT: PARAMS ARE NOT COMPLETELY
    if (checkParamsExists) throw 'some params missing';

    // GENERATE PARAMS
    dt.params.forEach((key, value) {
      params = {...params, key: Get.parameters[value]};
    });

    return dt.route + StringHelpers.makeParams(params);
  }
}
