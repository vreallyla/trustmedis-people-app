abstract class NotificationQuery {
  static String list = r"""
  query NotificationMany(
    $filter: NotificationFilter! = { isActive: { is: true } }
    $paging: OffsetPaging! = { limit: 10 }
    $sorting: [NotificationSort!]! = [{ field: id, direction: DESC }]
  ) {
    notificationMany(filter: $filter, paging: $paging, sorting: $sorting) {
      nodes {
        mNotif{
          id
          authorEmployee {
            pegawaiNama
            filePhoto {
              pathUrl
            }
          }
          priority
          title
          message
          date
          files {
            pathUrl
            extension
            originalName
            id
          }
        }
        content
        createdAt
        createdBy
        date
        employeeID
        id
        isActive
        readAt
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

  static String announceDetails=r"""
  query NotificationOne($id: ID!) {
    notificationOne(id: $id) {
      type
      mNotif{
        id
        authorEmployee {
          pegawaiNama
          filePhoto {
            pathUrl
          }
        }
        priority
        title
        message
        date
        files {
          pathUrl
          extension
          originalName
          id
        }
      }
    }
  }
  """;

  static String count = r"""
    query NotificationCount(
      $filter: NotificationFilter! = { isActive: { is: true } }
    ) {
      notificationMany(filter: $filter, paging: { limit: 1 }, sorting: []) {
        totalCount
      }
    }
  """;

  static String countSub = r"""
  subscription CountNotification($employeeId: Int!) {
    countNotification(employeeId: $employeeId)
  }
  """;

  static String readAll = r"""
    mutation ReadAllNotification($employeeID: Int!) {
      readAllNotification(input: { employeeID: $employeeID }) {
      id
      }
    }
  """;
}
