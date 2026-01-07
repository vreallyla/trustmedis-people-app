abstract class RForgotOvertimeQuery {
  static String reqList = r"""
    query RequestForgotAttendanceOvertimeMany(
  $filter: ForgotAttendanceOvertimeRequestFilter! = { isActive: { is: true } }
  $paging: OffsetPaging! = { limit: 10 }
) {
  requestForgotAttendanceOvertimeMany(
      filter: $filter
      paging: $paging
      sorting: [{direction:DESC field:entryDate}]
    ) {
      nodes {
        checkinTime
        checkoutTime
        createdAt
        createdBy
        description
        employeeId
        entryDate
        exitDate
        id
        isActive
        status
        type
        updatedAt
        updatedBy
      }
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
      totalCount
    }
  }
  """;

  static String approvalList = r"""
    query ApprovalForgotAttendanceOvertimeMany(
      $filter: ForgotAttendanceOvertimeApprovalFilter! = { isActive: { is: true } }
      $paging: OffsetPaging! = { limit: 10 }
    ) {
      approvalForgotAttendanceOvertimeMany(
        filter: $filter
        paging: $paging
        sorting: [{ field: createdAt, direction: DESC }]
      ) {
        nodes {
          comment
          createdAt
          createdBy
          dateApproval
          forgotAttendanceOvertimeRequest {
            id
            status
            type
            employee {
              pegawaiNama
            }
          }
          id
          isActive
          level
          status
          updatedAt
          updatedBy
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }

""";

  static String create = r"""
    mutation CreateForgotAttendanceOvertime(
      $input: ForgotAttendanceOvertimeRequestInput!
    ) {
      createForgotAttendanceOvertime(input: $input) {
        id
      }
    }
  """;

  static String update = r"""
    mutation UpdateForgotAttendanceOvertime(
      $id: ID!
      $update: ForgotAttendanceOvertimeRequestInput!
    ) {
      updateForgotAttendanceOvertime(input: { update: $update, id: $id }) {
        id
      }
    }
  """;

  static String approve = r"""
    mutation ApproveForgotAttendanceOvertimeRequest(
      $input: ForgotAttendanceOvertimeApprovalInput!
    ) {
      approveForgotAttendanceOvertimeRequest(input: $input) {
        id
      }
    }
  """;

  static String reqOne = r"""
    query RequestForgotAttendanceOvertimeOne($id: ID!) {
      requestForgotAttendanceOvertimeOne(id: $id) {
        approvals(
          filter: { isActive: { is: true } }, 
          sorting: [{ field: level, direction: ASC }]
        ) {
          id
          comment
          level
          status
          employee {
            id
            pegawaiNama
            filePhoto {
              pathUrl
            }
            jabatan {
              jabatan_nama
            }
          }
        }
        cancellationReason
        checkinTime
        checkoutTime
        createdAt
        createdBy
        description
        employee {
          pegawaiNama
          pegawaiNomor
          divisi {
            name
          }
          subDivisi {
            name
          }
        }
        employeeId
        entryDate
        exitDate
        id
        isActive
        status
        type
        updatedAt
        updatedBy
      }
    }
  """;

  static String cancelReq = r"""
    mutation CancelForgotAttendanceOvertimeRequest(
      $input: CancelForgotAttendanceOvertimeRequestInput!
    ) {
      cancelForgotAttendanceOvertimeRequest(input: $input) {
        id
      }
    }
  """;

  static String approvalOne = r"""
    query ApprovalForgotAttendanceOvertimeOne($id: ID!) {
      approvalForgotAttendanceOvertimeOne(id: $id) {
        comment
        createdAt
        createdBy
        dateApproval
        employeeId
        forgotAttendanceOvertimeRequest {
          approvals(filter: { isActive: { is: true } }, sorting: [{ field: level, direction: ASC }]) {
            id
            comment
            level
            status
            employee {
              id
              pegawaiNama
              filePhoto {
                pathUrl
              }
              jabatan {
                jabatan_nama
              }
            }
          }
          cancellationReason
          checkinTime
          checkoutTime
          createdAt
          createdBy
          description
          employee {
            pegawaiNama
            pegawaiNomor
            divisi {
              name
            }
            subDivisi {
              name
            }
          }
          employeeId
          entryDate
          exitDate
          id
          isActive
          status
          type
          updatedAt
          updatedBy
        }
        forgotAttendanceOvertimeRequestId
        id
        isActive
        level
        status
        updatedAt
        updatedBy
      }
    }
  """;
}
