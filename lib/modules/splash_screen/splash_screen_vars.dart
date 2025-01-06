abstract class SplashScreenVars {
  static String queryProfile = '''
    query getProfile{
      me {
        roles {
          desc
          id
          name
        }
        user {
          email
          employee {
            emp_name
            emp_nik
            profilePhoto
          }
          id
          isActive
        }
      }
    } 
''';
}
