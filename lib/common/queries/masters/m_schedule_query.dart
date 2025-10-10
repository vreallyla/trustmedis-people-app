class MScheduleQuery {
  static const String reqOne = r"""
    query ScheduleShiftEmployee(
      $filter: ScheduleShiftEmployeeFilter! = { isActive: { is: true } }
    ) {
      scheduleShiftEmployees(filter: $filter, paging: { limit: 1 }, sorting: []) {
        nodes {
          createdAt
          createdBy
          date
          employee {
            id
            pegawaiNama
            filePhoto {
              pathUrl
            }
          }
          id
          isActive
          scheduleId
          shift {
            id
            nama
          }
          shiftId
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

  static const String reqList = r"""
    query ScheduleShiftEmployees(
      $filter: ScheduleShiftEmployeeFilter! = { isActive: { is: true } }
      $paging: OffsetPaging! = { limit: 10 }
    ) {
      scheduleShiftEmployees(filter: $filter, paging: $paging, sorting: []) {
        nodes {
          createdAt
          createdBy
          date
          employee {
            id
            pegawaiNama
            filePhoto {
              pathUrl
            }
          }
          id
          isActive
          scheduleId
          shift {
            id
            nama
          }
          shiftId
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
}
