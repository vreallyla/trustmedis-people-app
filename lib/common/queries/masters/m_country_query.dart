class MCountryQuery {
  static const String list = r'''
  query GetAllCountry(
    $filter: CountryFilter!
    $paging: OffsetPaging
    $sorting: [CountrySort!]!
  ) {
    countries(filter: $filter, paging: $paging, sorting: $sorting) {
      totalCount
      nodes {
        negara_aktif
        negara_id
        negara_kode
        negara_nama
        negara_revised
      }
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
    }
  }
  ''';
}