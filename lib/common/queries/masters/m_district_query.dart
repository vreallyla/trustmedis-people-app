class MDistrictQuery {
  static const String list = r'''
  query GetAllDistrict(
    $filter: DistrictFilter!
    $paging: OffsetPaging!
    $sorting: [DistrictSort!]!
  ) {
    districts(filter: $filter, paging: $paging, sorting: $sorting) {
      totalCount
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
      nodes {
        kecamatan_aktif
        kecamatan_id
        kecamatan_kode
        kecamatan_nama
      }
    }
  }
  ''';
}
