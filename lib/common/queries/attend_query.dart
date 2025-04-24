abstract class AttendQuery {
  static String info = r'''
  query attendInfo {
    attendStatus {
      attends {
        checkinMap
        checkinMapDescription
        checkinTime
        checkoutMap
        checkoutMapDescription
        checkoutTime
        createdAt
        createdBy
        id
        isActive
        lateTime
        overTime
        pegawaiId
        updatedAt
        updatedBy
      }
      remainTime
      status
    }
  }
''';

  static String checkIn = r'''
  mutation attendCheckIn($map: String!, $loc: String) {
    checkIn(input: { checkinMap: $map, checkinMapDescription: $loc }) {
      checkinMap
      checkinMapDescription
      checkinTime
      checkoutMap
      checkoutMapDescription
      checkoutTime
      createdAt
      createdBy
      id
      isActive
      lateTime
      overTime
      pegawaiId
      updatedAt
      updatedBy
    }
  }
''';

  static String checkout = r'''
    mutation attendCheckOut($map: String!, $loc: String) {
      checkOut(input: { checkoutMap: $map, checkoutMapDescription: $loc }) {
        checkinMap
        checkinMapDescription
        checkinTime
        checkoutMap
        checkoutMapDescription
        checkoutTime
        createdAt
        createdBy
        id
        isActive
        lateTime
        overTime
        pegawaiId
        updatedAt
        updatedBy
      }
    }
''';

  static String checkRadiusDistances=r"""
    query CheckRadius($latLong: String!) {
      checkRadius(latLong: $latLong) {
        radiusAttendances {
          active
          address
          branch {
            nama
          }
          branchID
          code
          createdBy
          createdDate
          distanceToRadius
          employeeTypes(filter: { active: { is: true } }, sorting: []) {
            id
          }
          id
          inRadius
          latitude
          longitude
          name
          radius
          structures(filter: { active: { is: true } }, sorting: []) {
            id
          }
          updatedBy
          updatedDate
        }
        shift {
          aktif
          check_in_tolerance
          check_out_tolerance

          cluster_id
          color
          created_by
          created_date

          end_break
          end_day
          end_time
          id
          keterangan
          kode
          masterCluster {
            code
            name
          }
          nama
          start_break
          start_day
          start_time
          updated_by
          updated_date
        }
      }
    }
  """;
}
