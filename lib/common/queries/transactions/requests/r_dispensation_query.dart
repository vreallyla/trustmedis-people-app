abstract class RDispensationQuery {
  static String reqList = r"""
    query RequestDispensationMany(
      $filter: DispensationRequestFilter!
      $paging: OffsetPaging!
    ) {
      requestDispensationMany(
        filter: $filter
        paging: $paging
        sorting: [{ field: createdAt, direction: DESC }]
      ) {
        nodes {
          createdAt
          createdBy
          date
          description
          dispensationId
          cancellationReason
          dispensation{
            name
            type
          }
          employeeId
          endDate
          startDate
          endHour
          id
          isActive
          startHour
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

  static String approvalList = r"""
   query ApprovalDispensationMany(
    $filter: DispensationApprovalFilter! = { isActive: { is: true } }
    $paging: OffsetPaging! = { limit: 10 }
  ) {
    approvalDispensationMany(
      filter: $filter
      paging: $paging
      sorting: [{ field: createdAt, direction: ASC }]
    ) {
      nodes {
        comment
        createdAt
        createdBy
        dateApproval
        dispensationRequest {
          cancellationReason
          status
          employee {
            pegawaiNama
          }
          dispensation{
            name
            type
          }
          endDate
          startDate
          date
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
    mutation CreateDispensationRequest($input: DispensationRequestInput!) {
      createDispensationRequest(input: $input) {
        id
      }
    }
  """;

  static String approve = r"""
    mutation ApproveDispensationRequest($input: DispensationApprovalInput!) {
      approveDispensationRequest(input: $input) {
        id
      }
    }
  """;

  static String reqOne = r"""
    query RequestDispensationOne($id: ID!) {
      requestDispensationOne(id: $id) {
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
        createdAt
        createdBy
        date
        endDate
        startDate
        description
        dispensationId
        dispensation {
          id
          name
          type
          balance
        }
        employee {
          pegawaiNama
          pegawaiNomor
        }
        endHour
        id
        isActive
        startHour
        status
        updatedAt
        updatedBy
      }
    }
  """;

  static String approvalOne = r"""
    query ApprovalDispensationOne($id: ID!) {
      approvalDispensationOne(id: $id) {
        comment
        createdAt
        createdBy
        dateApproval
        dispensationRequest {
          date
          endDate
          startDate
          description
          dispensation {
            name
            type
          }
          dispensationId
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
          endHour
          id
          isActive
          startHour
          cancellationReason
          status
          updatedAt
          updatedBy
        }
        dispensationRequestId
        employeeId
        id
        isActive
        level
        status
        updatedAt
        updatedBy
      }
    }

  """;

  static String typeOpts = r"""
    query DispensationMany(
        $filter: DispensationFilter! = { isActive: { is: true } }
        $paging: OffsetPaging! = { limit: 10 }
      ) {
        dispensationMany(
          filter: $filter
          paging: $paging
          sorting: [{ field: name, direction: ASC }]
        ) {
          nodes {
            code
            createdAt
            createdBy
            description
            id
            isActive
            name
            type
            balance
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

  static String update = r"""
  mutation UpdateDispensationRequest(
    $id: ID!
    $update: DispensationRequestInput!
  ) {
    updateDispensationRequest(input: { id: $id, update: $update }) {
      id
    }
  }
  """;

  static String cancelReq = r"""
    mutation CancelDispensationRequest($input: CancelDispensationRequestInput!) {
      cancelDispensationRequest(input: $input) {
        id
      }
    }
  """;
}
