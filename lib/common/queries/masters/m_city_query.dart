class MCityQuery {
  static String list = '''
  query GetAllCity(
    \$filter: CityFilter!
    \$paging: OffsetPaging
    \$sorting: [CitySort!]!
  ) {
    cities(filter: \$filter, paging: \$paging, sorting: \$sorting) {
      totalCount
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
      nodes {
        kota_nama
        kota_kode
        kota_id
        kota_aktif
      }
    }
  }''';
}
