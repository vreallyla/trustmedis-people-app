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
}
