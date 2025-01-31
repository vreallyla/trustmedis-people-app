class MSubDistrictQuery {
  static const String list = r'''
  query GetAllSubdistrict(
    $filter: SubDistrictFilter!
    $paging: OffsetPaging!
    $sorting: [SubDistrictSort!]!
  ) {
    subDistricts(filter: $filter, paging: $paging, sorting: $sorting) {
      totalCount
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
      nodes {
        kelurahan_aktif
        kelurahan_id
        kelurahan_kode
        kelurahan_kodepos
        kelurahan_nama
      }
    }
  }
  ''';
}
