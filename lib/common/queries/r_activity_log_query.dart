abstract class RActivityLogQuery {
  static String reqList = r"""
query GetCalendarRecap($input: CalendarRecapInput!) {
  getCalendarRecap(input: $input) {
    days {
      date
      absent {
        id
        name
        description
      }
      attend {
        id
        locationIn
        locationOut
        startDateTime
        endDateTime
        startTime
        endTime
      }
      dispen {
        id
        name
        description
        startDateTime
        endDateTime
        startTime
        endTime
      }
      holiday {
        id
        name
        description
        startDateTime
        endDateTime
        startTime
        endTime
      }
      leave {
        id
        name
        description
        startDateTime
        endDateTime
        startTime
        endTime
      }
      overtime {
        id
        name
        description
        startDateTime
        endDateTime
        startTime
        endTime
      }
      shift {
        id
        name
        startBreak
        endBreak
      }
      type
    }
    endDate
    startDate
  }
}
""";
}
