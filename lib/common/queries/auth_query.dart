abstract class AuthQuery {
  static String check = r'''
    query checkAuth{
      me {
        pegawaiId
        createdAt
        createdBy
        email
        id
        isActive
        pegawaiId
        profilePhotoUrl
        profilePhotoFile {
          pathUrl
        }
        pegawai{
          id
          pegawaiLemburStatus
          pegawaiNama
          pegawaiNomor 
          pegawaiEmail
          pegawaiSubDivisiId
          pegawaiDivisiId
          divisi {
            name
          }
          subDivisi {
            name
          }
          filePhoto {
            pathUrl
          }
        }
        peran {
          createdAt
          createdBy
          id
          isActive
          isAdmin
          isUserHc
          kode
          nama
          updatedAt
          updatedBy
        }
        peranId
        updatedAt
        updatedBy
        username
      }
    }
''';

  static String loginWithOtp = r"""
    mutation (
      $email: String!
      $password: String!
      $otp: String!
      $deviceId: String!
      $token: String!
      $deviceInfo: String
    ) {
      loginByEmailAndOtp(
        fcm: { deviceId: $deviceId, token: $token, deviceInfo: $deviceInfo }
        input: { email: $email, password: $password, otp: $otp }
      ) {
        __typename
        ... on AuthUserResponse {
          token
          user {
            email
            pegawaiId
            profilePhotoUrl
            profilePhotoFile {
              pathUrl
            }
            profilePhotoFileId
            pegawai {
              pegawaiNama
              pegawaiNomor
              pegawaiEmail
              pegawaiSubDivisiId
              pegawaiDivisiId
              filePhotoId
              filePhoto {
                pathUrl
              }
            }
            peran {
              createdAt
              createdBy
              id
              isActive
              isAdmin
              isUserHc
              kode
              nama
              updatedAt
              updatedBy
            }
          }
        }
        ... on Error {
          message
        }
      }
    }
  """;

  static String reqOtp = r"""
    mutation reqOtp($email: String!, $password: String!) {
      requestOtp(input: { email: $email, password: $password }) {
        __typename
        ... on RequestOtpResponse {
          message
          otp
        }
        ... on Error {
          message
        }
      }
    }
  """;

  static String login = '''
  mutation loginByEmail(\$input: LoginUserInputByEmail!) {
  loginByEmail(input: \$input) {
    __typename
    ... on AuthUserResponse {
      token
       user {
        pegawaiId
        profilePhotoUrl
        profilePhotoFile {
          pathUrl
        }
        pegawai{
          pegawaiNama
          pegawaiNomor 
          pegawaiEmail
          pegawaiSubDivisiId
          pegawaiDivisiId
        }
         peran {
          createdAt
          createdBy
          id
          isActive
          isAdmin
          isUserHc
          kode
          nama
          updatedAt
          updatedBy
        }
      }
    }
    ... on Error {
      message
    }
  }
}
''';

  static String reqResetPassword = r"""
    mutation reqResetPassword($email: String!){
      requestResetPassword(input: { email: $email }){
        ... on RequestResetPasswordResponse{
          message
          token
          link
        }
        ... on Error {
          message
        }
      }
    }
  """;

  static String fcmTokenCreate = '''
    mutation fcmTokenInput(
      \$deviceId: String!
      \$token: String!
      \$deviceInfo: String
    ) {
      userFcmCreateOrUpdate(
        input: { deviceId: \$deviceId, token: \$token, deviceInfo: \$deviceInfo }
      ) {
        id
      }
    }
  ''';

  static String refreshToken = r'''
    query (
      $token: String!
      $deviceId: String!
      $tokenFcm: String!
      $deviceInfo: String
    ) {
      refreshToken(
        token: $token
        fcm: { deviceId: $deviceId, token: $tokenFcm, deviceInfo: $deviceInfo }
      ) {
        ... on AuthUserResponse {
          token
          user {
            id
          }
        }
        ... on Error {
          __typename
          message
        }
      }
    }

  ''';

  static String logout = r'''
    mutation {
      logout {
        ... on Error {
          __typename
          message
        }
        ... on InvalidInputError {
          __typename
          errors {
            field
            messages
          }
          message
        }
        ... on Success {
          __typename
          message
        }
      }
    }
  ''';
}
