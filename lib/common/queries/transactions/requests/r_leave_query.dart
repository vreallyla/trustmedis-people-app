abstract class RLeaveQuery {
  static String reqList = r"""
    query RequestLeaveMany(
      $filter: LeaveRequestFilter! = {}
      $paging: OffsetPaging! = { limit: 10 }
    ) {
      requestLeaveMany(
        filter: $filter
        paging: $paging
        sorting: [{ field: requestDate, direction: DESC }]
      ) {
        nodes {
          actualTotalDays
          createdAt
          createdBy
          description
          employeeId
          endDate
          id
          isActive
          leave {
            id
            name
          }
          leaveId
          requestDate
          startDate
          status
          totalDays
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
    query ApprovalLeaveMany(
      $filter: LeaveApprovalFilter! = { isActive: { is: true } }
      $paging: OffsetPaging! = { limit: 10 }
    ) {
      approvalLeaveMany(
        filter: $filter
        paging: $paging
        sorting: [{ direction: DESC, field: createdAt }]
      ) {
        nodes {
          comment
          createdAt
          createdBy
          dateApproval

          id
          isActive
          leaveRequest {
            leave {
              id
              name
            }
            status
            employee {
              id
              pegawaiNama
              pegawaiNomor
            }
            requestDate
            startDate
            endDate
          }
          leaveRequestId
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
    mutation CreateLeaveRequest($input: LeaveRequestInput!) {
      createLeaveRequest(input: $input) {
        id
      }
    }
  """;

  static String update = r"""
    mutation UpdateLeaveRequest($id: ID!, $update: LeaveRequestInput!) {
      updateLeaveRequest(input: { update: $update, id: $id }) {
        id
      }
    }
  """;

  static String approve = r"""
    mutation ApproveLeaveRequest($input: LeaveApprovalInput!) {
      approveLeaveRequest(input: $input) {
        id
      }
    }
  """;

  static String reqOne = r"""
    query RequestLeaveOne($id: ID!) {
      requestLeaveOne(id: $id) {
        cancellationReason
        actualTotalDays
        approvals(
          filter: { isActive: { is: true } }
          sorting: [{ direction: ASC, field: level }]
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
        createdAt
        createdBy
        file {
          pathUrl
          extension
          originalName
          id
        }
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
        details(
          filter: { isActive: { is: true } }
          sorting: [{ field: date, direction: ASC }]
        ) {
          date
        }
        leave {
          id
          name
        }
        leaveId
        requestDate
        startDate
        endDate
        status
        totalDays
        updatedAt
        updatedBy
      }
    }
  """;

  static String cancelReq=r"""
    mutation CancelLeaveRequest($input: CancelLeaveRequestInput!) {
      cancelLeaveRequest(input: $input) {
        id
      }
    }
  """;

  static String approvalOne = r"""
    query ApprovalLeaveOne($id: ID!) {
      approvalLeaveOne(id: $id) {
        comment
        createdAt
        createdBy
        dateApproval
        id
        isActive
        leaveRequest {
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
          actualTotalDays
          cancellationReason
          createdAt
          createdBy
          description
          details(filter: {}, sorting: [{ field: date, direction: ASC }]) {
            id
            date
          }
          file {
            pathUrl
            extension
            originalName
            id
          }
          employee {
            pegawaiNomor
            pegawaiNama
            divisi {
              name
            }
            subDivisi {
              name
            }
          }
          responsibleEmployee {
            pegawaiNomor
            pegawaiNama
            divisi {
              name
            }
            subDivisi {
              name
            }
          }
          employeeId
          endDate
          id
          isActive
          leave {
            name
          }
          leaveId
          requestDate
          startDate
          status
          totalDays
          updatedAt
          updatedBy
        }
        leaveRequestId
        level
        status
        updatedAt
        updatedBy
      }
    }
  """;

  static String typeOpts = r"""
    query masterLeaveMany(
      $filter: MasterLeaveFilter! = { isActive: { is: true } }
      $paging: OffsetPaging! = { limit: 50 }
    ) {
      masterLeaveMany(
        filter: $filter
        paging: $paging
        sorting: [{ field: name, direction: ASC }]
      ) {
        nodes {
          id
          name
          balance
          isBackdate
          backdateLimitation
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }
  """;

  static String countReqDays = r"""
  mutation CountTotalDaysLeave($input: CountTotalDaysLeaveInput!) {
    countTotalDaysLeave(input: $input) {
      dates {
        date
        day
        type
      }
      requestDays
      totalDays
      totalHolidays
    }
  }
  """;

  static String typeDetails = r"""
    query MasterLeaveOne($id: ID!, $employeeId: Int!, $period: String!) {
      masterLeaveOne(id: $id) {
        balance
        id
        name
        employeeBalances(
          filter: {
            employeeID: { eq: $employeeId }
            isActive: { is: true }
            and: [
              { startPeriod: { lte: $period } }
              { endPeriod: { gte: $period } }
            ]
          }
          sorting: []
        ) {
          approvedBalance
          createdAt
          createdBy
          employeeID
          endPeriod
          finalBalance
          id
          isActive
          leaveID
          startBalance
          startPeriod
          updatedAt
          updatedBy
          usedBalance
        }
        type
        updatedAt
        updatedBy
      }
    }
  """;
}
