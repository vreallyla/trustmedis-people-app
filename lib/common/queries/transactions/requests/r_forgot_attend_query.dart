abstract class RForgotAttendQuery {
  static String reqList = r"""
    query RequestForgotAttendanceMany(
      $filter: ForgotAttendanceRequestFilter!
      $paging: OffsetPaging!
    ) {
      requestForgotAttendanceMany(
        filter: $filter
        paging: $paging
        sorting: [
        { field: entryDate, direction: DESC },
        { field: createdAt, direction: DESC }
        ]
      ) {
        nodes {
          createdAt
          createdBy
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

  static String cancelReq = r"""
    mutation CancelForgotAttendanceRequest(
      $input: CancelForgotAttendanceRequestInput!
    ) {
      cancelForgotAttendanceRequest(input: $input) {
        id
      }
    }
  """;

  static String approvalList = r"""
    query ApprovalForgotAttendanceMany(
      $filter: ForgotAttendanceApprovalFilter!
      $paging: OffsetPaging!
    ) {
      approvalForgotAttendanceMany(
        filter: $filter
        paging: $paging
        sorting: [{ field: createdAt, direction: DESC }]
      ) {
        nodes {
          createdAt
          dateApproval
          forgotAttendanceRequest {
            employee {
              pegawaiNama
            }
            type
            status
          }

          id
          isActive
          level
          status
          updatedAt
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
    mutation CreateForgotAttendance($input: ForgotAttendanceRequestInput!) {
      createForgotAttendance(input: $input) {
        id
      }
    }
  """;

  static String update = r"""
    mutation UpdateForgotAttendance(
      $id: ID!
      $update: ForgotAttendanceRequestInput!
    ) {
      updateForgotAttendance(input: { id: $id, update: $update }) {
        id
      }
    }
  """;

  static String approve = r"""
    mutation ApproveForgotAttendanceRequest(
      $input: ForgotAttendanceApprovalInput!
    ) {
      approveForgotAttendanceRequest(input: $input) {
        id
      }
    }
  """;

  static String reqOne = r"""
    query RequestForgotAttendanceOne($id: ID!) {
      requestForgotAttendanceOne(id: $id) {
        approvals(
          filter: { isActive: { is: true } }
          sorting: [{ field: level, direction: ASC }]
        ) {
            id
          comment
          level
          status
          employee {
            id
            pegawaiNama
            pegawaiNomor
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
          divisi{
            name
          }
          subDivisi{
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

  static String approvalOne = r"""
    query ApprovalForgotAttendanceOne($id: ID!) {
      approvalForgotAttendanceOne(id: $id) {
        comment
        createdAt
        createdBy
        dateApproval
        forgotAttendanceRequest {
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
            divisi{
              name
            }
            subDivisi{
              name
            }
          }
          entryDate
          exitDate
          id
          isActive
          status
          type
          updatedAt
          updatedBy
        }
        forgotAttendanceRequestId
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
