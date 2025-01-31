class MBranchQuery {
  static String list = r'''
  query GetAllBranch(
    $filter: BranchFilter!
    $paging: OffsetPaging!
    $sorting: [BranchSort!]!
  ) {
    masterBranchMany(filter: $filter, paging: $paging, sorting: $sorting) {
      totalCount
      nodes {
        alamat
        email
        id
        isActive
        jenis
        kelurahanId
        kode
        kodepos
        nama
        negaraId

        rt
        rw
        telepon
      }
      pageInfo {
        hasNextPage
        hasPreviousPage
      }
    }
  }
''';
}
