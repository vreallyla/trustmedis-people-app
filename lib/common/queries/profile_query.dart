abstract class ProfileQuery {
  static String updateProfilePic = '''
    mutation updateProfile(\$file: ImageFile) {
      updateProfile(input: {}, profilePhoto: \$file) {
        profilePhotoUrl
        profilePhotoFile {
          pathUrl
        }
        pegawai {
          pegawaiEmail
          pegawaiNama
        }
      }
    }
''';

  static String details = '''
    query getProfile {
      me {
        profilePhotoUrl
        profilePhotoFile {
          pathUrl
        }
        email
        pegawai {
          id
          pegawaiEmail
          pegawaiNama
          pegawaiNomor
          pegawaiHp
          pegawaiTglLahir
          umur
          pegawaiTglLahir
          filePhotoId
          filePhoto {
            pathUrl
          }
        }
      }
    }
''';

  static String biodataDetails = '''
    query getBiodata {
      me {
        pegawai {
          id
          pegawaiNama
          pegawaiNomor
          kotaLahir {
            kota_id
            kota_nama
          }
          pegawaiTglLahir
          umur
          pegawaiBahasa
          pegawaiAgama {
            agama_id
            agama_nama
          }
          pegawaiKewarganegaraan
          suku {
            suku_id
            suku_nama
          }
          pegawaiKelamin
          cabang {
            id
            nama
          }
        }
      }
    }
''';

  static String addressDetails = '''
    query getAddress {
      me {
        pegawai {
          id
          pegawaiAlamat
          pegawaiRt
          pegawaiRw
          pegawaiKelurahanId
          pegawaiKelurahan {
            kelurahan_nama
          }
          pegawaiKecamatanId
          pegawaiKecamatan {
            kecamatan_nama
          }
          pegawaiKotaId
          pegawaiKota {
            kota_nama
          }
          pegawaiPropinsiId
          pegawaiPropinsi {
            propinsi_nama
          }
          pegawaiNegaraId
          pegawaiNegara {
            negara_nama
          }
          pegawaiKodepos
          pegawaiAlamatDomisili
          pegawaiRtDomisili
          pegawaiRwDomisili
          pegawaiKelurahanDomisiliId
          pegawaiKelurahanDomisili {
            kelurahan_nama
          }
          pegawaiKecamatanDomisiliId
          pegawaiKecamatanDomisili {
            kecamatan_nama
          }
          pegawaiKotaDomisiliId
          pegawaiKotaDomisili {
            kota_nama
          }
          pegawaiPropinsiDomisiliId
          pegawaiPropinsiDomisili {
            propinsi_nama
          }
          pegawaiNegaraDomisiliId
          pegawaiNegaraDomisili {
            negara_nama
          }
          pegawaiKodeposDomisili
          contacts(filter: { pegawaikontak_jenis: { eq: 0 } }, sorting: []) {
            pegawaikontak_id
            pegawaikontak_data
            pegawaikontak_provider
          }
          emails(filter: { pegawaikontak_jenis: { eq: 1 } }, sorting: []) {
            pegawaikontak_id
            pegawaikontak_data
          }
        }
      }
    }
''';

  static String educationDetails = '''
    query getAddress {
      me {
        pegawai {
          id
          educations(
            filter: { 
              pegawaipendidikan_aktif: { eq: "y" }
              pegawaipendidikan_pendidikan_terakhir: { is: true }
            }
            sorting: [
              {
                direction: ASC
                field: pegawaipendidikan_tahun_lulus
                nulls: NULLS_LAST
              }
            ]
          ) {
            pegawaipendidikan_id
            pegawaipendidikan_universitas_id
            pegawaipendidikan_ijazah_file_id
            pegawaipendidikan_jenjang
            pegawaipendidikan_nama_jurusan
            pegawaipendidikan_tahun_lulus
            pegawaipendidikan_lembaga
            pegawaipendidikan_pendidikan_terakhir
            university{
              id,
              name
            }
            certificate {
              pathUrl
              originalName 
              extension
            }
          }
        }
      }
    }
''';

  static String strDetails = '''
    query getAddress {
      me {
        pegawai {
          id
          permits(
            filter: { isActive: { is: true }, type: { eq: "STR" } }
            sorting: [
              { field: createdAt, direction: DESC }
            ]
          ) {
            id
            permitNumber
            issuedDate
            type
            expiredDate
            permitDocument {
              id
              pathUrl
              originalName
              mimeType
              extension
            }
          }
        }
      }
    }
''';

  static String sipDetails = '''
    query getAddress {
      me {
        pegawai {
          id
          permits(
            filter: { isActive: { is: true }, type: { eq: "SIP" } }
            sorting: [
              { field: createdAt, direction: DESC }
            ]
          ) {
            id
            permitNumber
            issuedDate
            type
            expiredDate
            permitDocument {
              id
              pathUrl
              originalName
              mimeType
              extension
            }
          }
        }
      }
    }
''';

  static String strSipDetails = '''
    query getAddress {
      me {
        pegawai {
          id
          permits(
            filter: { isActive: { is: true }, type: { in: ["SIP","STR"] } }
            sorting: [
              { field: createdAt, direction: DESC }
            ]
          ) {
            id
            permitNumber
            issuedDate
            type
            expiredDate
            permitDocument {
              id
              pathUrl
              originalName
              mimeType
              extension
            }
          }
        }
      }
    }
''';

  static String educationAllDetails = '''
    query getAddress {
      me {
        pegawai {
          id
          educations(
            filter: { 
              pegawaipendidikan_aktif: { eq: "y" }
            }
            sorting: [
              {
                direction: ASC
                field: pegawaipendidikan_tahun_lulus
                nulls: NULLS_LAST
              }
            ]
          ) {
            pegawaipendidikan_id
            pegawaipendidikan_universitas_id
            pegawaipendidikan_ijazah_file_id
            pegawaipendidikan_jenjang
            pegawaipendidikan_nama_jurusan
            pegawaipendidikan_tahun_lulus
            pegawaipendidikan_lembaga
            pegawaipendidikan_pendidikan_terakhir
            university{
              id,
              name
            }
            certificate {
              pathUrl
              originalName 
              extension
            }
          }
        }
      }
    }
''';

  static String certificateTraineDetails = '''
    query getAddress {
      me {
        pegawai {
          id
          licenses(filter: { pegawailisensi_jenis: { eq: 0 } }, sorting: []) {
            pegawailisensi_id
            pegawailisensi_no
            name
            expiryDate
            effectiveDate
            fileId
            file {
              pathUrl
              originalName
              extension 
            }
          }
          trainings(filter: { pegawailisensi_jenis: { eq: 1 } }, sorting: []) {
            pegawailisensi_id
            pegawailisensi_no
            name
            expiryDate
            effectiveDate
            fileId
            file {
              pathUrl
              originalName
              extension
            }
          }
        }
      }
    }
''';

  static String familyDetails = '''
    query getFamilies {
      me {
        pegawai {
          id
          families(filter: {}, sorting: []) {
            id
            nik
            name
            dateOfBirth
            memberStatus
            childNumber
            occupation
            maritalStatus
          }
        }
      }
    }
''';

  static String medicalReport = '''
  query getProfile {
    me {
      pegawai {
        pegawaiGolDarah
      }
    }
  }
''';

  static String updateProfile = '''
    mutation updateProfile(
      \$employee_number: String
      \$name: String
      \$date_of_birth: String
      \$phone_number: String
      \$email: String
    ) {
      updateProfile(
        input: {
          pegawaiNomor: \$employee_number
          pegawaiEmail: \$email
          pegawaiTglLahir: \$date_of_birth
          pegawaiNama: \$name
          pegawaiHp: \$phone_number
        }
      ) {
        id
      }
    }

''';

  static String updateSpesificData = r'''
  mutation UpdateEmployee($input: EmployeeUpdateInput!) {
    updateOneEmployee(input: $input) {
      id
      pegawaiNama
      pegawaiEmail
      filePhoto {
        pathUrl
      }
    }
  }
''';

  static String updateMedicalReport = '''
    mutation updateProfile(\$blood: String) {
      updateProfile(input: { pegawaiGolDarah: \$blood }) {
        id
        email
        pegawai {
          pegawaiGolDarah
          pegawaiEmail
          pegawaiTglLahir
          pegawaiEmail
          pegawaiNomor
          pegawaiNama
        }
      }
    }

''';
}
