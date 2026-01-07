abstract class ROvertimeQuery {
  static String reqList = r"""
    query RequestOvertimeMany(
      $filter: OvertimeRequestFilter!
      $paging: OffsetPaging!
    ) {
      requestOvertimeMany(filter: $filter, paging: $paging, sorting: [{direction:DESC,field:startDate}]) {
        nodes {
          id
          startDate
          endDate
          totalMinute
          overtime {
            name
          }
          status
          approvals(filter: { isActive: { is: true } }, sorting: []) {
            status
          }
        }
        totalCount
        pageInfo {
          hasPreviousPage
          hasNextPage
        }
      }
    }
  """;

  static String approveList = r"""
    query ApprovalOvertimeMany(
      $filter: OvertimeApprovalFilter!
      $paging: OffsetPaging!
    ) {
      approvalOvertimeMany(
        filter: $filter
        paging: $paging
        sorting: [{ field: createdAt, direction: ASC }]
      ) {
        nodes {
          id
          comment
          createdAt
          createdBy
          dateApproval
          employee {
            pegawaiEmail
            id
            pegawaiNama
          }
          employeeId
          id
          isActive
          level
          overtimeRequest {
            status
            checkRadius
            totalMinute
            startHour
            endHour
            id
            startDate
            endDate
            totalMinute
            overtime {
              name
            }
            employee {
            pegawaiEmail
            id
            pegawaiNama
            divisi{
              name
            }
            subDivisi{
              name
            }
          }
          }
          overtimeRequestId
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

  static String approveDetail= r"""
    query ApprovalOvertimeOne($id: ID!) {
      approvalOvertimeOne(id: $id) {
        __typename
        id
        overtimeRequest {
          cancellationReason
          status
          checkRadius
          checkin
          checkout
          approvals(filter: { isActive: { is: true } }, sorting: []) {
            comment
            dateApproval
            employee {
              pegawaiNama
              filePhoto {
                pathUrl
              }
              jabatan {
                jabatan_nama
              }
              pegawaiNomor
              divisi {
                name
              }
              subDivisi {
                name
              }
            }
            id
            level
            status
            updatedAt
            updatedBy
          }
          createdAt
          createdBy
          startDate
          checkRadius
          endDate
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
          endHour
          id
          isActive
          overtime {
            id
            name
          }
          startHour
          target
          totalMinute
          updatedAt
          updatedBy
        }
        updatedAt
        updatedBy
      }
    }
  """;

  static String reqDetail = r"""
    query RequestOvertimeOne($id: ID!) {
      requestOvertimeOne(id: $id) {
        cancellationReason
        status
        checkRadius
        checkin
        checkout
        approvals(filter: { isActive: { is: true } }, sorting: []) {
          comment
          dateApproval
          employee {
            pegawaiNama
            pegawaiNomor
            filePhoto {
              pathUrl
            }
            jabatan {
              jabatan_nama
            }
            divisi {
              name
            }
            subDivisi{
              name
            }
          }
          id
          level
          status
          updatedAt
          updatedBy
        }
        createdAt
        createdBy
        startDate
        checkRadius
        endDate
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
        endHour
        id
        isActive
        overtime {
          id
          name
        }
        startHour
        target
        totalMinute
        updatedAt
        updatedBy
      }
    }
  """;

  static String cancelReq = r"""
    mutation CancelOvertimeRequest($input: CancelOvertimeRequestInput!) {
      cancelOvertimeRequest(input: $input) {
        id
      }
    }
  """;

  static String reqTypes = r"""
    query MasterOvertimeMany($name:String){
      masterOvertimeMany(
          filter: { isActive: { eq: "y" }, name:{iLike:$name} }
        paging: { limit: 50 }
        sorting: [{ field: name, direction: ASC }]
      ) {
        __typename
        nodes {
          id
          name
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }
  """;

  static String checkIn = r"""
    mutation CheckinOvertime($input: AttendanceOvertimeInput!) {
      checkinOvertime(input: $input) {
       id
      }
    }
  """;
  static String checkOut = r"""
    mutation CheckoutOvertime($input: AttendanceOvertimeInput!) {
      checkoutOvertime(input: $input) {
       id
      }
    }
  """;

  static String create = r"""
    mutation CreateOvertimeRequest($input: OvertimeRequestCreateInput!) {
      createOvertimeRequest(input: $input) {
        id
      }
    }
  """;

  static String update = r"""
    mutation UpdateOvertimeRequest($id: ID!, $update: OvertimeRequestCreateInput!) {
      updateOvertimeRequest(input: { id: $id, update: $update }) {
        id
      }
    }
  """;

  static String approvalAsign = r"""
    mutation ApproveOvertimeRequest($input: OvertimeApprovalInput!) {
      approveOvertimeRequest(input: $input) {
        id
      }
    }
  """;
}
