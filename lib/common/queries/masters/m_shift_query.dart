abstract class MShiftQuery {
  static const list = r'''
    query mShiftList($q: String) {
      shifts(
        filter: {
          aktif: { is: true }
          nama: { like: $q }
        }
        paging: { limit: 50 }
        sorting: [{ field: nama, direction: ASC }]
      ) {
        nodes {
          id
          nama
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }
  ''';

  static const listByEqEmployeeId = r'''
    query mShiftList($employeeId: ID!, $q: String) {
      shifts(
        filter: {
          aktif: { is: true }
          nama: { like: $q }
          employees: { id: { eq: $employeeId } }
        }
        paging: { limit: 50 }
        sorting: [{ field: nama, direction: ASC }]
      ) {
        nodes {
          id
          nama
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
