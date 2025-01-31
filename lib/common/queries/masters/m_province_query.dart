class MProvinceQuery {
  static const String list = r'''
  query GetAllProvince(
    $filter: ProvinceFilter!
    $paging: OffsetPaging
    $sorting: [ProvinceSort!]!
  ) {
    provinces(filter: $filter, paging: $paging, sorting: $sorting) {
      totalCount
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
      nodes {
        propinsi_aktif
        propinsi_id
        propinsi_kode
        propinsi_nama
        }
    }
  }
  ''';
}
