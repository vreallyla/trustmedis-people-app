import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/address_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/biodata_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/certificate_traine_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/education_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/family_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/str_sip_model.dart';

class ProfileDetailVars {
  static String kEmployeNumb = 'pegawaiNomor';
  static String kName = 'pegawaiNama';
  static String kPlaceOfBirth = 'pegawaiTempatLahir';
  static String kDateofBirth = 'pegawaiTglLahir';
  static String kAge = 'umur';
  static String kLaguage = 'pegawaiBahasa';
  static String kReligion = 'pegawaiAgamaId';
  static String kNationlity = 'pegawaiKewarganegaraan';
  static String kRace = 'pegawaiSuku';
  static String kBranch = 'pegawaiCabangId';
  static String kgender = 'pegawaiKelamin';

// CONTACT & ADDRESS
  static String kCountry = 'pegawaiNegaraId';
  static String kProvicen = 'pegawaiPropinsiId';
  static String kCity = 'pegawaiKotaId';
  static String kDistrict = 'pegawaiKecamatanId';
  static String kSubDistrict = 'pegawaiKelurahanId';
  static String kAddress = 'pegawaiAlamat';
  static String kRt = 'pegawaiRt';
  static String kRw = 'pegawaiRw';
  static String kPostCode = 'pegawaiKodepos';

// FAMILY RECORD
  static String kChildNumber = 'childNumber';
  static String kDateOfBirth = 'dateOfBirth';
  static String kEmployeeFamilyID = 'employeeFamilyID';
  static String kMaritalStatus = 'maritalStatus';
  static String kMemberStatus = 'memberStatus';
  static String kFamilyName = 'name';
  static String kNik = 'nik';
  static String kOccupation = 'occupation';

  // EDUCATION
  static String kCertificatePictureID = 'certificatePictureID';
  static String kEducationID = 'educationID';
  static String kEducationLevel = 'educationLevel';
  static String kGraduationYear = 'graduationYear';
  static String kInstitution = 'institution';
  static String kLastEducation = 'lastEducation';
  static String kMajor = 'major';
  static String kUniversityID = 'universityID';

  // CERTIFICATE & TRAINE
  static String kTypeCertificateTraine = 'type';
  static String kLicenseID = 'licenseID';
  static String kLicenseNumber = 'licenseNumber';
  static String kLicenseName = 'licenseName';
  static String kEffectiveDate = 'effectiveDate';
  static String kExpiryDate = 'expiryDate';
  static String kFileId = 'fileId';
  static String kFileUrl = 'fileUrl';
  static String kFileSrc = 'fileSrc';

  // STR & SIP
  static String kExpiredDate = 'expiredDate';
  static String kIssuedDate = 'issuedDate';
  static String kPermitDocumentID = 'permitDocumentID';
  static String kPermitID = 'permitID';
  static String kPermitNumber = 'permitNumber';
  static String kType = 'type';

  final tabs = [
    ComboBoxModel(value: 'biodata', label: 'Data Diri'),
    ComboBoxModel(value: 'address', label: 'Alamat dan Kontak'),
    ComboBoxModel(value: 'education', label: 'Pendidikan'),
    ComboBoxModel(
        value: 'cetificate_traine', label: 'Sertifikat dan Pelatihan'),
    ComboBoxModel(value: 'family', label: 'Data Keluarga'),
    ComboBoxModel(value: 'str_sip', label: 'Data STR dan SIP'),
  ];

  final laguageOpts = ["Bahasa Indonesia", "English", "Melayu"];
  final nationOpts = ["Indonesia"];

  final maritalOpts = ["Kawin", "Belum Kawin"];
  final memberOpts = ["Suami", "Istri", "Anak"];
  final educationLevelOpts = ['D3', 'D4', 'S1', 'S2', 'S3'];
  final certificateTraineOpts = ['Sertifikat', 'Pelatihan'];

  BiodataModel biodata = BiodataModel();
  AddressModel address = AddressModel();
  EducationModel? education;
  StrSipModel? str = StrSipModel();
  StrSipModel? sip = StrSipModel();
  List<CertificateTraineModel> certificates = [];
  List<CertificateTraineModel> trainings = [];
  List<FamilyModel> families = [];
}
