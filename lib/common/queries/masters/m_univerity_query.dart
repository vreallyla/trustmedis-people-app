class MUniversityQuery {
  static String list = '''
  query UniversityMany(
    \$filter: UniversityFilter!
    \$paging: OffsetPaging!
    \$sort: [UniversitySort!]!
  ) {
    universityMany(filter: \$filter, paging: \$paging, sorting: \$sort) {
      totalCount
      nodes {
        accreditation
        cityID
        code
        createdAt
        createdBy
        id
        isActive
        name
        updatedAt
        updatedBy
        city {
          kota_aktif
          kota_id
          kota_kode
          kota_nama
        }
      }
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
    }
  }
''';
}
