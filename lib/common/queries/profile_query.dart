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
        pegawai {
          pegawaiEmail
          pegawaiNama
          pegawaiNomor
          pegawaiHp
          pegawaiTglLahir
          umur
          pegawaiTglLahir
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
