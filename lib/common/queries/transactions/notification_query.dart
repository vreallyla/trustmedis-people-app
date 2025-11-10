abstract class NotificationQuery {
  static String list = r"""
  query NotificationMany(
    $filter: NotificationFilter! = { isActive: { is: true } }
    $paging: OffsetPaging! = { limit: 10 }
    $sorting: [NotificationSort!]! = [{ field: date, direction: DESC }]
  ) {
    notificationMany(filter: $filter, paging: $paging, sorting: $sorting) {
      nodes {
        authorEmployee {
          pegawaiNama
          filePhoto {
            pathUrl
          }
        }
        content
        createdAt
        createdBy
        date
        effectiveDate
        employeeID
        title
        message
        files {
          pathUrl
          extension
          originalName
          id
        }
        id
        isActive
        priority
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

  static String details=r"""
  query NotificationOne($id: ID!) {
    notificationOne(id: $id) {
      authorEmployee {
        pegawaiNama
        filePhoto {
          pathUrl
        }
      }
      content
      createdAt
      createdBy
      date
      effectiveDate
      employeeID
      title
      message
      files {
        pathUrl
        extension
        originalName
        id
      }
      id
      isActive
      priority
      readAt
      status
      type
      updatedAt
      updatedBy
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
