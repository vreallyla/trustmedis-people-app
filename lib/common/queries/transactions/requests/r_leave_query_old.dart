import 'package:trustmedis_careezy/common/constants/page_list.dart';

enum RLeaveStatusType { all, pending, approved, rejected }

abstract class RLeaveQuery {
  static String statusPending = 'PENDING';
  static String statusApproved = 'APPROVED';
  static String statusRejected = 'REJECTED';
  static const int rowLimit = PageList.limitMd;

  static String reqList(RLeaveStatusType? status) {
    // filter replacing
    String statusFinal = '';

    if (status == RLeaveStatusType.pending) {
      statusFinal = ', approvals: { status: { eq: "$statusPending" } }';
    }
    if (status == RLeaveStatusType.approved) {
      statusFinal =
          ', approvals: { status: { notIn: ["$statusRejected", "$statusPending"] } }';
    }
    if (status == RLeaveStatusType.rejected) {
      statusFinal =
          ', approvals: { status: { eq: "$statusRejected", is: null } }';
    }

    return """
      query tLeaveRequestList(\$employeeId: Int!, \$offset:Int! = 0) {
        leaveRequests(
          filter: { aktif: { is: true }, pegawaiId:{eq: \$employeeId}$statusFinal }
          paging: { limit: $rowLimit,offset: \$offset }
          sorting: [{ field: created_date, direction: DESC }]
        ) {
          nodes {
            id
            tanggalPengajuan
            jenisCuti{
              name
            }
            approvals(
              filter: { aktif: { is: true } }
              sorting: [{ direction: ASC, field: status }]
            ) {
              id
              status
            }
          }
          pageInfo {
            hasNextPage
            hasPreviousPage
          }
          totalCount
        }
      }

""";
  }

  static String reqDetails = """
    query (\$leaveId: ID!) {
      leaveRequest(id: \$leaveId) {
        aktif
        alasan
        pegawai {
          pegawaiNama
          pegawaiNomor
        }
        approvals(
          filter: { aktif: { is: true } }
          sorting: [{ field: level, direction: ASC }]
        ) {
          id
          level
          status
          pegawai {
            pegawaiNama
            pegawaiNomor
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
        }
        id
        jenisCuti {
          name
        }
        jumlahHari
        tanggalAkhir
        tanggalAwal
        tanggalPengajuan
      }
    }

""";

  static String receiveList = """
    query tLeaveReceiveList(
      \$employeeId: Int!
      \$offset: Int! = 0
      \$status: String! = "$statusPending"
      \$level: Int! = 1
    ) {
      leaveApprovals(
        filter: {
          aktif: { is: true }
          pegawaiId: { eq: \$employeeId }
          status: { eq: \$status }
          level: { eq: \$level }
        }
        paging: { limit: $rowLimit, offset: \$offset }
        sorting: [{ field: created_date, direction: DESC }]
      ) {
        nodes {
          id

          transaksiCuti {
            id
            tanggalPengajuan
            jenisCuti {
              name
            }
            jumlahHari
            pegawai {
              pegawaiNama
              pegawaiNomor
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
""";

  static String typeList = """
    query LeaveType(\$employeeId: Int!, \$q: String) {
      leaveBalanceMany(
        filter: {
          aktif: { is: true }
          pegawaiId: { eq: \$employeeId }
          cuti: { name: { like: \$q } }
        }
        paging: { limit: 50 }
        sorting: []
      ) {
        nodes {
          cuti {
            id
            name
            code
          }
          saldoAkhir
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }
  """;

  static String create = """
    mutation createLeave(
      \$typeId: Int!
      \$employeeId: Int!
      \$dateStart: String!
      \$dateEnd: String!
      \$reason: String = null
    ) {
      createLeaveRequest(
        input: {
          jenisId: \$typeId
          pegawaiId: \$employeeId
          tanggalAkhir: \$dateEnd
          tanggalAwal: \$dateStart
          alasan: \$reason
        }
      ) {
        id
      }
    }
  """;

  static String approve = """
    mutation approveLeave(
      \$approvalId: Int!
      \$status: String! = "PENDING"
      \$level: Int! = 1
    ) {
      approveLeaveRequest(
        input: { cutiApprovalId: \$approvalId, status: \$status, level: \$level }
      ) {
        id
      }
    }
""";
}
