import 'package:collection/collection.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/loading_keys.dart';
import 'package:simfonia_hcis/common/constants/message.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';
import 'package:simfonia_hcis/common/controllers/auth_global_controller.dart';
import 'package:simfonia_hcis/common/controllers/loading_controller.dart';
import 'package:simfonia_hcis/common/models/toast_message_model.dart';
import 'package:simfonia_hcis/common/queries/profile_query.dart';

import 'package:simfonia_hcis/common/utils/graphql_helpers.dart';
import 'package:simfonia_hcis/common/utils/log.dart';
import 'package:simfonia_hcis/common/utils/toast_helpers.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/address_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/biodata_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/certificate_traine_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/education_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/family_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/str_sip_model.dart';

import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';

class ProfileDetailController extends GetxController {
  final vars = ProfileDetailVars().obs;

  final tabActive = ProfileDetailVars().tabs[0].value.obs;
  final isLoading = true.obs;
  final isCreate = false.obs;

  final graphql = GraphQLHelper();

  final authC = Get.find<AuthCredentialController>();

  final loadingC = Get.find<LoadingController>();
  final loadingKey = LoadingKeys.preview;

  late Worker _everTabChanges;

  @override
  void onInit() {
    super.onInit();

    _everTabChanges = ever(tabActive, (active) {
      isLoading.value = true;

      isCreate.value = ProfileDetailVars()
          .tabs
<<<<<<< HEAD
          .whereIndexed((i, _) => [3, 4].contains(i))
=======
          .whereIndexed((i, _) => [3,4].contains(i))
>>>>>>> 45cdea73a17321876977b089d3ae949cd81ac0a6
          .map<String>((e) => e.value)
          .toList()
          .contains(active);
      onLoad();
    });
  }

  @override
  void onReady() {
    onLoad();

    super.onReady();
  }

  @override
  onClose() {
    _everTabChanges.dispose();
    super.onClose();
  }

  Future<void> onLoad() async {
    isLoading.value = true;

// DATA DIRI
    if (tabActive.value == ProfileDetailVars().tabs[0].value) {
      await getBiodata();
    }

// CONTACT & ADDRESS
    if (tabActive.value == ProfileDetailVars().tabs[1].value) {
      await getAddress();
    }

// EDUCATION
    if (tabActive.value == ProfileDetailVars().tabs[2].value) {
      await getEducation();
    }

// CERTIFICATE & TRAINING
    if (tabActive.value == ProfileDetailVars().tabs[3].value) {
      await getCertificateTraine();
    }

// FAMILY RECORD
    if (tabActive.value == ProfileDetailVars().tabs[4].value) {
      await getFamilies();
    }

// STR & SIP
    if (tabActive.value == ProfileDetailVars().tabs[5].value) {
      await getStrSip();
    }

    isLoading.value = false;
  }

  Future<void> getBiodata() async {
    final fetch = await graphql.run(
      ProfileQuery.biodataDetails,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;
    final Map<String, dynamic> employee = response['pegawai'] ?? {};

    authC.vars.value.employeeName = employee['pegawaiNama'] ?? '';
    vars.value.biodata = BiodataModel(
      id: employee['id'],
      employeeNumb: employee['pegawaiNomor'],
      employeeName: employee['pegawaiNama'],
      placeOfBirth: (employee['kotaLahir'] ?? {})['kota_nama'],
      placeOfBirthId: (employee['kotaLahir'] ?? {})['kota_id'].toString(),
      dob: employee['pegawaiTglLahir'],
      age: employee['umur'],
      laguage: employee['pegawaiBahasa'],
      laguageId: employee['pegawaiBahasa'],
      religion: (employee['pegawaiAgama'] ?? {})['agama_nama'],
      religionId: (employee['pegawaiAgama'] ?? {})['agama_id'].toString(),
      nationlity: employee['pegawaiKewarganegaraan'],
      nationlityId: employee['pegawaiKewarganegaraan'].toString(),
      race: (employee['suku'] ?? {})['suku_nama'],
      raceId: (employee['suku'] ?? {})['suku_id'].toString(),
      branch: (employee['cabang'] ?? {})['nama'],
      branchId: (employee['cabang'] ?? {})['id'].toString(),
      gender: employee['pegawaiKelamin'] == 'L' ? 'Laki-laki' : 'Perempuan',
    );

    authC.updateProfile(name: employee['pegawaiNama']);

    Logger().info(response);
  }

  Future<void> getAddress() async {
    final fetch = await graphql.run(
      ProfileQuery.addressDetails,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;
    final Map<String, dynamic> employee = response['pegawai'] ?? {};

    vars.value.address = AddressModel(
        id: employee['id'],
        countryId: employee['pegawaiNegaraId'],
        countryName: employee['pegawaiNegara']?['negara_nama'],
        provinceId: employee['pegawaiPropinsiId'],
        provinceName: employee['pegawaiPropinsi']?['propinsi_nama'],
        cityId: employee['pegawaiKotaId'],
        cityName: employee['pegawaiKota']?['kota_nama'],
        districtId: employee['pegawaiKecamatanId'],
        districtName: employee['pegawaiKecamatan']?['kecamatan_nama'],
        subdistrictId: employee['pegawaiKelurahanId'],
        subdistrictName: employee['pegawaiKelurahan']?['kelurahan_nama'],
        streetAddress: employee['pegawaiAlamat'],
        rt: employee['pegawaiRt'],
        rw: employee['pegawaiRw'],
        postcode: employee['pegawaiKodepos'],
        email: (employee['emails'])
            .map<String>((dt) => dt['pegawaikontak_data'].toString())
            .toList() as List<String>,
        phoneProvider: (employee['contacts'] ?? [])
            .map<AddressProviderModel>(
              (dt) => AddressProviderModel(
                id: int.parse(dt['pegawaikontak_id'].toString()),
                phoneNumber: dt['pegawaikontak_data'],
                provider: dt['pegawaikontak_provider'],
              ),
            )
            .toList()
   
        );

    Logger().info(response);
  }

  Future<void> getEducation() async {
    final fetch = await graphql.run(
      ProfileQuery.educationDetails,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;

    final List<dynamic> refs = response['pegawai']?['educations'] ?? [];

    if (response.isEmpty) return;

    final Map<String, dynamic> education = refs.isNotEmpty ? refs[0] : {};

    vars.value.education = EducationModel(
      id: int.parse(response['pegawai']['id'].toString()),
      fileID: education['pegawaipendidikan_ijazah_file_id'] != null
          ? int.parse(education['pegawaipendidikan_ijazah_file_id'].toString())
          : null,
      fileUrl: education['certificate']?['pathUrl'],
      educationID: education['pegawaipendidikan_id'] != null
          ? int.parse(education['pegawaipendidikan_id'].toString())
          : null,
      educationLevel: education['pegawaipendidikan_jenjang'],
      graduationYear: education['pegawaipendidikan_tahun_lulus'],
      institution: education['pegawaipendidikan_lembaga'],
      major: education['pegawaipendidikan_nama_jurusan'],
      universityID: education['university']?['id'] != null
          ? int.parse(education['university']['id'].toString())
          : null,
      universityName: education['university']?['name'],
      fileName: education['certificate']?['originalName'] != null
          ? (education['certificate']?['originalName'] +
              '.' +
              education['certificate']?['extension'])
          : null,
    );

    Logger().info(response);
  }

  Future<void> getCertificateTraine() async {
    final fetch = await graphql.run(
      ProfileQuery.certificateTraineDetails,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;
    final Map<String, dynamic> employee = response['pegawai'] ?? {};

    vars.value.biodata.id = employee['id'];

    vars.value.certificates = (employee['licenses'] ?? [])
        .map<CertificateTraineModel>(
          (dt) => CertificateTraineModel(
            licenseID: int.parse((dt?['pegawailisensi_id'] ?? 0).toString()),
            licenseNumber: dt?['pegawailisensi_no'] ?? '',
            licenseName: dt?['name'] ?? '',
            effectiveDate: dt['effectiveDate'] != null
                ? DateTime.parse(dt['effectiveDate'])
                : DateTime.now(),
            expiryDate: dt['expiryDate'] != null
                ? DateTime.parse(dt['expiryDate'])
                : DateTime.now(),
            fileId: dt['fileId'] != null
                ? int.parse(dt['fileId'].toString())
                : null,
            fileUrl: dt?['file']?['pathUrl'],
            fileSrc: dt?['file']?['originalName'] != null
                ? '${dt['file']['originalName']}.${dt['file']['extension']}'
                : null,
          ),
        )
        .toList();

    vars.value.trainings = (employee['trainings'] ?? [])
        .map<CertificateTraineModel>(
          (dt) => CertificateTraineModel(
            licenseID: int.parse((dt?['pegawailisensi_id'] ?? 0).toString()),
            licenseNumber: dt?['pegawailisensi_no'] ?? '',
            licenseName: dt?['name'] ?? '',
            effectiveDate: dt['effectiveDate'] != null
                ? DateTime.parse(dt['effectiveDate'])
                : DateTime.now(),
            expiryDate: dt['expiryDate'] != null
                ? DateTime.parse(dt['expiryDate'])
                : DateTime.now(),
            fileId: dt['fileId'] != null
                ? int.parse(dt['fileId'].toString())
                : null,
            fileUrl: dt?['file']?['pathUrl'],
            fileSrc: dt?['file']?['originalName'] != null
                ? '${dt['file']['originalName']}.${dt['file']['extension']}'
                : null,
          ),
        )
        .toList();
  }

  Future<void> getFamilies() async {
    final fetch = await graphql.run(
      ProfileQuery.familyDetails,
    );

    if (fetch == null) return;

    final Map<String, dynamic> response = fetch;
    final Map<String, dynamic> employee = response['pegawai'] ?? {};

    vars.value.families = (employee['families'] ?? [])
        .map<FamilyModel>(
          (dt) => FamilyModel(
            childNumber: dt['childNumber'] != null
                ? int.parse(dt['childNumber'].toString())
                : null,
            employeeFamilyID:
                dt['id'] != null ? int.parse(dt['id'].toString()) : null,
            dateOfBirth: dt['dateOfBirth'],
            maritalStatus: dt['maritalStatus'],
            memberStatus: dt['memberStatus'],
            familyName: dt['name'],
            nik: dt['nik'],
            occupation: dt['occupation'],
          ),
        )
        .toList();
  }

  Future<void> getStrSip() async {
    final strFetch = await graphql.run(
      ProfileQuery.strDetails,
    );
    final sipFetch = await graphql.run(
      ProfileQuery.sipDetails,
    );

    if (sipFetch == null || strFetch == null) return;

    final Map<String, dynamic> strResponse =
        strFetch['pegawai']['permits']?.isNotEmpty
            ? strFetch['pegawai']['permits'][0]
            : {};
    final Map<String, dynamic> strDoc = strResponse['permitDocument'] ?? {};

    final Map<String, dynamic> sipResponse =
        sipFetch['pegawai']['permits']?.isNotEmpty
            ? sipFetch['pegawai']['permits'][0]
            : {};
    final Map<String, dynamic> sipDoc = sipResponse['permitDocument'] ?? {};

    vars.value.sip = StrSipModel(
        userId: int.parse(sipFetch['pegawai']['id'].toString()),
        issuedDate: sipResponse['issuedDate'] != null
            ? DateTime.parse(sipResponse['issuedDate'])
            : null,
        expiredDate: sipResponse['expiredDate'] != null
            ? DateTime.parse(sipResponse['issuedDate'])
            : null,
        permitDocumentID: sipDoc['id'] != null ? int.parse(sipDoc['id']) : null,
        permitDocumentName: sipDoc['id'] != null
            ? (sipDoc['originalName'] + '.' + sipDoc['extension'])
            : null,
        permitDocumentUrl: sipDoc['pathUrl'],
        permitID: sipResponse['id'] != null
            ? int.parse(sipResponse['id'].toString())
            : null,
        permitNumber: sipResponse['permitNumber'],
        type: "SIP");

    vars.value.str = StrSipModel(
        userId: int.parse(strFetch['pegawai']['id'].toString()),
        issuedDate: strResponse['issuedDate'] != null
            ? DateTime.parse(strResponse['issuedDate'])
            : null,
        expiredDate: strResponse['expiredDate'] != null
            ? DateTime.parse(strResponse['issuedDate'])
            : null,
        permitDocumentID: strDoc['id'] != null ? int.parse(strDoc['id']) : null,
        permitDocumentName: strDoc['id'] != null
            ? (strDoc['originalName'] + '.' + strDoc['extension'])
            : null,
        permitDocumentUrl: strDoc['pathUrl'],
        permitID: strResponse['id'] != null
            ? int.parse(strResponse['id'].toString())
            : null,
        permitNumber: strResponse['permitNumber'],
        type: "STR");
  }

  Future<void> onEdit() async {
    final resp = await Get.toNamed(RouteKeys().profileEdit);

    if (resp == true) {
      ToastHelpers().run(ToastMessageModel(
          message: Message.update('profile'),
          typeMsg: ToastMessageType.success));
    }
  }
}
