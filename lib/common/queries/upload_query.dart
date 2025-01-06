abstract class UploadQuery {
  static String upload = r"""
    mutation UploadFile($input: UploadFileInput!) {
      uploadFile(input: $input) {
        aktif
        created_by
        created_date
        extension
        id
        mimeType
        originalName
        pathKey
        pathUrl
        size
        storageType
        updated_by
        updated_date
      }
    }
  """;
}
