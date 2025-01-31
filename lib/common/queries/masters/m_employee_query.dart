class MEmployeeQuery {
  static const listByShift = r'''
    query employeeList(
      $q: String!
      $escapeEmployeeId: ID!
      $pegawaiShiftId: Int!
      $limit: Int = 50
      $offset: Int = 0
    ) {
      employeeMany(
        filter: {
          pegawaiNama: { iLike: $q }
          id: { neq: $escapeEmployeeId }
          pegawaiShiftId: { eq: $pegawaiShiftId }
        }
        paging: { limit: $limit, offset: $offset }
        sorting: []
      ) {
        nodes {
          id
          pegawaiNama
          posisi {
            tingkat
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

  static const opts = r"""
    query EmployeeMany($filter: EmployeeFilter!, $paging: OffsetPaging!) {
      employeeMany(
        filter: $filter
        paging: $paging
        sorting: [{ field: pegawaiNama, direction: ASC }]
      ) {
        nodes {
          id
          pegawaiNama
          pegawaiNomor
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }

    """;

  static const details = r"""
    query employeeDetails($id: ID!) {
      employeeOne(id: $id) {
        id
        pegawaiNama
        pegawaiSubDivisiId
        pegawaiDivisiId
      }
    }
  """;
}
