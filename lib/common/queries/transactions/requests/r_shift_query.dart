import 'package:trustmedis_careezy/common/constants/page_list.dart';

enum RShiftStatusType { all, pending, approved, rejected }

abstract class RShiftQuery {
  static String statusPending = 'PENDING';
  static String statusApproved = 'APPROVED';
  static String statusRejected = 'REJECTED';
  static const int rowLimit = PageList.limitMd;

  static String? parseStatusToString(RShiftStatusType ref) {
    String? resp;

    if (RShiftStatusType.pending == ref) {
      resp = statusPending;
    } else if (RShiftStatusType.approved == ref) {
      resp = statusApproved;
    } else if (RShiftStatusType.rejected == ref) {
      resp = statusRejected;
    }

    return resp;
  }

  static RShiftStatusType parseStatusToEnum(String? ref) {
    RShiftStatusType? resp = RShiftStatusType.all;

    // ignore: unrelated_type_equality_checks
    if (RShiftStatusType.pending == ref) {
      resp = RShiftStatusType.pending;
      // ignore: unrelated_type_equality_checks
    } else if (RShiftStatusType.approved == ref) {
      resp = RShiftStatusType.approved;
      // ignore: unrelated_type_equality_checks
    } else if (RShiftStatusType.rejected == ref) {
      resp = RShiftStatusType.rejected;
    }

    return resp;
  }

  static String reqList({RShiftStatusType? status}) {
    // filter replacing
    String statusFinal = '';

    if (status == RShiftStatusType.pending) {
      statusFinal = ', approvals: { status: { eq: "$statusPending" } }';
    }
    if (status == RShiftStatusType.approved) {
      statusFinal =
          ', approvals: { status: { notIn: ["$statusRejected", "$statusPending"] } }';
    }
    if (status == RShiftStatusType.rejected) {
      statusFinal =
          ', approvals: { status: { eq: "$statusRejected", is: null } }';
    }

    return '''
     query shiftReqList(\$pegawaiId: Int!, \$offset:Int!) {
        shiftChanges(
          filter: { aktif: { is: true }, pegawaiId: { eq: \$pegawaiId }$statusFinal }
          paging: { limit: $rowLimit, offset: \$offset }
          sorting: [
              { field: created_date, direction: DESC }
          ]
        ) {
          nodes {
            approvals(filter: { aktif: { is: true } }, sorting: []) {
              status
            }
            id
            tanggalTukar
            pegawaiPenerima {
              pegawaiNama
              user {
                profilePhotoUrl
              }
            }
          }
          pageInfo {
            hasNextPage
            hasPreviousPage
          }
          totalCount
        }
      }
    ''';
  }

  static const String createReq = r'''
      mutation shiftReqcreateOne(
        $pegawaiId: Int!
        $pegawaiIdKepada: Int!
        $shiftIdAkhir: Int!
        $shiftIdAwal: Int!
        $tanggalTukar: String!
        $alasanTukar: String!
      ) {
        createShiftChange(
          input: {
            pegawaiId: $pegawaiId
            pegawaiIdKepada: $pegawaiIdKepada
            shiftIdAkhir: $shiftIdAkhir
            shiftIdAwal: $shiftIdAwal
            tanggalTukar: $tanggalTukar
            alasanTukar:$alasanTukar
          }
        ) {
          id
          tanggalTukar
        }
      }
    ''';

  static String reqDetail = r'''
    query detailById($id: ID!) {
      shiftChange(id: $id) {
        approvals(
          filter: { aktif: { is: true } }
          sorting: [{ field: level, direction: ASC }]
        ) {
          id
          pegawai {
            pegawaiNama
            user {
              profilePhotoUrl
              peran {
                nama
              }
            }
            posisi {
              jabatan_nama
            }
          }
          comment
          status
        }

        pegawaiPemohon {
          pegawaiNama
          pegawaiNomor
        }
        alasanTukar
        shiftIdAkhir
        shiftIdAwal
        tanggalTukar
        shiftAwal {
          nama
        }
        shiftAkhir {
          nama
        }
      }
    }

  ''';

  static String receiveList = '''
    query ShiftApprovalByShiftReceiver(\$employeeId:Int!, \$offset:Int! = 0, \$status:String! ="PENDING", \$level:Int! = 1, \$prevLevel:Int! = 1 ) {
      shiftChangeApprovals(
        filter: { aktif: { is: true }, pegawaiId: { eq: \$employeeId }, level: { eq: \$level }, status: { eq: \$status } }
        paging: { limit: $rowLimit, offset: \$offset }
        sorting: [
          { field: created_date, direction: DESC }
        ]
      ) {
        nodes {
          id
          pegawai{
            pegawaiNama
            user{
              profilePhotoUrl
            }
          }
          shiftChange {
            id
            tanggalTukar
            pegawaiIdKepada
            approvals(
              filter: { aktif: { is: true }, level: { eq: \$prevLevel } }
              sorting: [{ field: level, direction: ASC }]
            ) {
                status
            }
          }
          status
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }

  ''';

  static String receiveDetails = r'''
    query shiftReceiveDetails($receiveId: ID!, $prevLevel:Int! = 1){
      shiftChangeApproval(id: $receiveId) {
        id
        shiftChange {
          pegawaiPemohon {
            pegawaiNama
            pegawaiNomor
          }
          approvals(
              filter: { aktif: { is: true }, level: { eq: $prevLevel } }
              sorting: [{ field: level, direction: ASC }]
            ) {
                status
            }
          alasanTukar
          tanggalTukar
          shiftAwal {
            nama
          }
          shiftAkhir {
            nama
          }
        }
        status
      }
    }

  ''';

  static String approve = r'''
    mutation approveShift($status: String!, $approvalId: Int!, $comment: String, $level: Int! = 1) {
      approveShiftChange(
        input: {
          shiftChangeApprovalId: $approvalId
          status: $status
          comment: $comment
          level: $level
        }
      ) {
        id
      }
    }
  ''';
}
