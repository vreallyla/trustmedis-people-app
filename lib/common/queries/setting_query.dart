class SettingQuery {
  static String details = r"""
    query GetSettingByKey($key: String!) {
        getAppSettingByKey(key: $key) {
            createdAt
            createdBy
            description
            id
            isActive
            key
            label
            platform
            type
            updatedAt
            updatedBy
            value
        }
    }
""";
}
