abstract class RShiftSwitchQuery {
  static String reqList = r"""
    query RequestShiftMany(
      $filter: ShiftChangeFilter! = { aktif: { is: true } }
      $paging: OffsetPaging! = { limit: 10 }
    ) {
      requestShiftChangeMany(
        filter: $filter
        paging: $paging
        sorting: [{ direction: DESC, field: tanggalTukar }]
      ) {
        nodes {
          aktif
          alasanTukar
          status
          approvals(filter: { aktif: { is: true } }, sorting: []) {
            status
          }
          created_by
          created_date
          id
          pegawaiId
          pegawaiIdKepada
          shiftAkhir {
            nama
          }
          shiftIdAkhir
          shiftIdAwal
          tanggalTukar
          updated_by
          updated_date
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }
  """;

  static String approvalList = r"""
   query ShiftChangeApprovals(
      $filter: ShiftChangeApprovalFilter! = {
        aktif: { is: true }
        shiftChange: { aktif: { is: true } }
      }
      $paging: OffsetPaging! = { limit: 10 }
    ) {
      shiftChangeApprovals(
        filter: $filter
        paging: $paging
        sorting: [{ direction: DESC, field: created_date }]
      ) {
        nodes {
          id
          status
          shiftChange {
            aktif
            alasanTukar
            status
            created_by
            created_date
            id
            pegawaiId
            pegawaiIdKepada
            shiftAkhir {
              nama
            }
            pegawaiPemohon {
              pegawaiNama
            }
            shiftIdAkhir
            shiftIdAwal
            tanggalTukar
            updated_by
            updated_date
          }
        }
        pageInfo {
          hasNextPage
          hasPreviousPage
        }
        totalCount
      }
    }
""";

  static String create = r"""
    mutation CreateShiftRequest($input: ShiftChangeInput!) {
      createShiftChange(input: $input) {
        id
      }
    }
  """;

  static String update = r"""
  mutation UpdateShiftChange($input: ShiftChangeUpdateInput!) {
    updateShiftChange(input: $input) {
      id
    }
  }
""";

  static String approve = r"""
   mutation ApproveShiftRequest($input: ShiftChangeApprovalInput!) {
      approveShiftChange(input: $input) {
        id
      }
    }
  """;

  static String reqOne = r"""
    query RequestShiftReqOne($id: ID!) {
      requestShiftChangeOne(id: $id) {
        status
        aktif
        alasanTukar
        cancellationReason
        approvals(filter: { aktif: { is: true } }, sorting: [{ field: level, direction: ASC }]) {
          aktif
          comment
          created_by
          created_date
          dateApproval
          id
          pegawai {
            pegawaiNama
            jabatan {
              jabatan_nama
            }
          }
          pegawaiId
          status
          tukarShiftId
          updated_by
          updated_date
        }
        created_by
        created_date
        id
        pegawaiId
        pegawaiIdKepada
        pegawaiPemohon {
          id
          pegawaiNama
          pegawaiNomor
          divisi {
            name
          }
          subDivisi {
            name
          }
        }
        pegawaiPenerima {
          id
          pegawaiNama
          pegawaiNomor
          divisi {
            name
          }
          subDivisi {
            name
          }
        }
        shiftAkhir {
          id
          nama
        }
        shiftAwal {
          id
          nama
        }
        shiftIdAkhir
        shiftIdAwal
        tanggalTukar
        updated_by
        updated_date
      }
    }
  """;

  static String cancelReq = r"""
    mutation CancelShiftChange($input: CancelShiftChangeInput!) {
      cancelShiftChange(input: $input) {
        id
      }
    }
  """;

  static String approvalOne = r"""
   query RequestShiftApprovalOne($id: ID!) {
      shiftChangeApproval(id: $id) {
        aktif
        comment
        created_by
        created_date
        dateApproval
        id
        status
        tukarShiftId
        updated_by
        updated_date
        shiftChange {
          approvals(filter: { aktif: { is: true } }, sorting: [{ field: level, direction: ASC }]) {
            aktif
            comment
            created_by
            created_date
            dateApproval
            id
            pegawai {
              pegawaiNama
              jabatan {
                jabatan_nama
              }
            }
            pegawaiId
            status
            tukarShiftId
            updated_by
            updated_date
          }
          cancellationReason
          status
          aktif
          alasanTukar
          created_by
          created_date
          id
          pegawaiId
          pegawaiIdKepada
          pegawaiPemohon {
            id
            pegawaiNama
            pegawaiNomor
            divisi {
              name
            }
            subDivisi {
              name
            }
          }
          pegawaiPenerima {
            id
            pegawaiNama
            pegawaiNomor
            divisi {
              name
            }
            subDivisi {
              name
            }
          }
          shiftAkhir {
            nama
          }
          shiftAwal {
            nama
          }
          shiftIdAkhir
          shiftIdAwal
          tanggalTukar
          updated_by
          updated_date
        }
      }
    }
  """;
}
