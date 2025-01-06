class Message {
  static String update(String? name) => 'update ${name ?? 'data'} successfully';
  static String create(String? name) => 'create ${name ?? 'data'} successfully';

  static String approve(String? name) =>
      'Approved ${name ?? 'data'} successfully';
  static String reject(String? name) =>
      'Rejected ${name ?? 'data'} successfully';

  static String warnGlobal() => 'Ada Kesalahan!';
  static String warnGlobalMsg() => 'terjadi kesalahan, silakan ulangi lagi';

  static String warnChooseData(String? name) =>
      'Please Choose ${name ?? 'data'}';

  static String btnDisabled(String? name) => 'tombol $name tidak aktif';

  static String btnLoading(String? name) => '$name sedang dikirim';
}
