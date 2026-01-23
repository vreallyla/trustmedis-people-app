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

  static String listV2 = r"""
    query NotificationMany(
      $filter: NotificationFilter! = { isActive: { is: true } }
      $paging: OffsetPaging! = { limit: 10 }
      $sorting: [NotificationSort!]! = { field: id, direction: DESC }
    ) {
      notificationMany(sorting: $sorting, paging: $paging, filter: $filter) {
        totalCount
        nodes {
          type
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
          senderEmployee {
            pegawaiNama
            filePhoto {
              pathKey
              pathUrl
              mimeType
            }
          }
        }
      }
    }
  """;

  static String announceDetails = r"""
  query MasterNotificationOne($id: ID!) {
    masterNotificationOne(id: $id) {
      __typename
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
