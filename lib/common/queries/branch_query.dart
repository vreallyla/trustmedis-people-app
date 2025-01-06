class BranchQuery {
  static String getOpts = r"""
    query BranchOpts {
        branchOptions {
          alamat
          createdAt
          createdBy
          email
          id
          kode
          nama
          isActive
          jenis
        }
      }
""";
}
