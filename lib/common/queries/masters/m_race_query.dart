class MRaceQuery {
  static const String list = r'''
  query GetAllRace(
    $filter: RaceFilter!
    $paging: OffsetPaging
    $sorting: [RaceSort!]!
  ) {
    races(filter: $filter, paging: $paging, sorting: $sorting) {
      totalCount
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
      nodes {
        suku_aktif
        suku_id
        suku_keterangan
        suku_nama
      }
    }
  }
''';
}
