class MReligionQuery {
  static String list = '''
  query GetAllReligion(
    \$filter: ReligionFilter!
    \$paging: OffsetPaging
    \$sorting: [ReligionSort!]!
  ) {
    religions(filter: \$filter, paging: \$paging, sorting: \$sorting) {
      totalCount
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
      nodes {
        agama_aktif
        agama_id
        agama_keterangan
        agama_nama
      }
    }
  }
''';
}
