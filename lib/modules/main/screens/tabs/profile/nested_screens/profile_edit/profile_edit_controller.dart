// ignore_for_file: unnecessary_cast

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_branch_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_city_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_country_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_district_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_province_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_race_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_religion_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_subdistrict_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_univerity_query.dart';
import 'package:trustmedis_careezy/common/queries/profile_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/certificate_traine_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/models/family_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_vars.dart';

class ProfileEditController extends GetxController {
  final gql = GraphQLHelper();

  final queryParams = Get.parameters; // Mendapatkan query params sebagai Map

  final detailC = Get.find<ProfileDetailController>();
  final dialogC = Get.find<DialogMessageConttroler>();

  final id = ''.obs;

  final isLoading = false.obs;

  final vars = ProfileEditVars().obs;

  final isDisabledChildNumb = true.obs;

  final biodataForm = FormHelpers(formData: {
    ProfileDetailVars.kEmployeNumb: TextEditingController().obs,
    ProfileDetailVars.kName: TextEditingController().obs,
    ProfileDetailVars.kPlaceOfBirth: <ComboBoxModel>[].obs,
    ProfileDetailVars.kDateofBirth: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kAge: TextEditingController().obs,
    ProfileDetailVars.kLaguage: <ComboBoxModel>[].obs,
    ProfileDetailVars.kReligion: <ComboBoxModel>[].obs,
    ProfileDetailVars.kNationlity: <ComboBoxModel>[].obs,
    ProfileDetailVars.kRace: <ComboBoxModel>[].obs,
    ProfileDetailVars.kBranch: <ComboBoxModel>[].obs,
    ProfileDetailVars.kgender: TextEditingController().obs,
  });

  final addressForm = FormHelpers(formData: {
    ProfileDetailVars.kCountry: <ComboBoxModel>[].obs,
    ProfileDetailVars.kProvicen: <ComboBoxModel>[].obs,
    ProfileDetailVars.kCity: <ComboBoxModel>[].obs,
    ProfileDetailVars.kDistrict: <ComboBoxModel>[].obs,
    ProfileDetailVars.kSubDistrict: <ComboBoxModel>[].obs,
    ProfileDetailVars.kAddress: TextEditingController().obs,
    ProfileDetailVars.kRt: TextEditingController().obs,
    ProfileDetailVars.kRw: TextEditingController().obs,
    ProfileDetailVars.kPostCode: TextEditingController().obs,
  });

  final certificateTraineName = ''.obs;
  final certificateTraineNumb = ''.obs;
  final certificateTraineForm = FormHelpers(formData: {
    ProfileDetailVars.kTypeCertificateTraine: <ComboBoxModel>[].obs,
    ProfileDetailVars.kLicenseNumber: TextEditingController().obs,
    ProfileDetailVars.kLicenseName: TextEditingController().obs,
    ProfileDetailVars.kEffectiveDate: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kExpiryDate: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kFileId: <InputFilesModel>[].obs,
  });

  final familyForm = FormHelpers(formData: {
    ProfileDetailVars.kChildNumber: TextEditingController().obs,
    ProfileDetailVars.kDateOfBirth: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kMaritalStatus: <ComboBoxModel>[].obs,
    ProfileDetailVars.kMemberStatus: <ComboBoxModel>[].obs,
    ProfileDetailVars.kFamilyName: TextEditingController().obs,
    ProfileDetailVars.kNik: TextEditingController().obs,
    ProfileDetailVars.kOccupation: TextEditingController().obs,
  });

  final educationForm = FormHelpers(formData: {
    ProfileDetailVars.kCertificatePictureID: <InputFilesModel>[].obs,
    ProfileDetailVars.kEducationLevel: <ComboBoxModel>[].obs,
    ProfileDetailVars.kGraduationYear: TextEditingController().obs,
    ProfileDetailVars.kMajor: TextEditingController().obs,
    ProfileDetailVars.kUniversityID: <ComboBoxModel>[].obs,
  });

  final isStrActive = true.obs;
  final isSipActive = true.obs;
  final isStrFilled = false.obs;
  final isSipFilled = false.obs;
  final strForm = FormHelpers(formData: {
    ProfileDetailVars.kPermitNumber: TextEditingController().obs,
    ProfileDetailVars.kExpiredDate: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kIssuedDate: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kPermitDocumentID: <InputFilesModel>[].obs,
  });

  final sipForm = FormHelpers(formData: {
    ProfileDetailVars.kPermitNumber: TextEditingController().obs,
    ProfileDetailVars.kExpiredDate: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kIssuedDate: (null as DateTime?).obs as Rx<DateTime?>,
    ProfileDetailVars.kPermitDocumentID: <InputFilesModel>[].obs,
  });

  late Worker _everDobChanges;

  late Worker _everAddressProvinceChanges;
  late Worker _everAddressCityChanges;
  late Worker _everAddressDistrictChanges;

  late Worker _everFamilyMemberStatusChanges;

  late Worker _everStrIssuedDateChanges;
  late Worker _everStrExpiredDateChanges;
  late Worker _everStrActiveChanges;
  late Worker _everSipIssuedDateChanges;
  late Worker _everSipExpiredDateChanges;
  late Worker _everSipActiveChanges;

  late Worker _everCertificateEffectiveDateChanges;
  late Worker _everCertificateExpiredChanges;

  @override
  void onInit() {
    super.onInit();

// DATA DIRI
    _everDobChanges =
        ever(biodataForm.getDateValues(ProfileDetailVars.kDateofBirth), (date) {
      if (date == null) return;
      calculateAge(date);
    });

// CONTACT & ADDRESS
    _everAddressProvinceChanges = ever(
        addressForm.getComboBoxValues(ProfileDetailVars.kProvicen), (country) {
      addressForm.getComboBoxValues(ProfileDetailVars.kCity).value = [];
      addressForm.getComboBoxValues(ProfileDetailVars.kDistrict).value = [];
      addressForm.getComboBoxValues(ProfileDetailVars.kSubDistrict).value = [];
    });

    _everAddressCityChanges =
        ever(addressForm.getComboBoxValues(ProfileDetailVars.kCity), (country) {
      addressForm.getComboBoxValues(ProfileDetailVars.kDistrict).value = [];
      addressForm.getComboBoxValues(ProfileDetailVars.kSubDistrict).value = [];
    });

    _everAddressDistrictChanges = ever(
        addressForm.getComboBoxValues(ProfileDetailVars.kDistrict), (country) {
      addressForm.getComboBoxValues(ProfileDetailVars.kSubDistrict).value = [];
    });

    // CERTIFICATE & TRAINING
    _everCertificateEffectiveDateChanges = ever(
        certificateTraineForm.getDateValues(ProfileDetailVars.kEffectiveDate),
        (__) {
      if (checkCertificateTrainingDateInvalid()) {
        certificateTraineForm.formData[ProfileDetailVars.kExpiryDate]!.value =
            null;
      }
    });
    _everCertificateExpiredChanges =
        ever(certificateTraineForm.getDateValues(ProfileDetailVars.kExpiryDate),
            (__) {
      if (checkCertificateTrainingDateInvalid()) {
        certificateTraineForm
            .formData[ProfileDetailVars.kEffectiveDate]!.value = null;
      }
    });

// FAMILY RECORD
    _everFamilyMemberStatusChanges =
        ever(familyForm.getComboBoxValues(ProfileDetailVars.kMemberStatus),
            (status) {
      isDisabledChildNumb.value = status[0].value != 'Anak';
      if (status[0].value != 'Anak') {
        familyForm.getTextController(ProfileDetailVars.kChildNumber).text = '';
      }
    });

    // STR SIP
    _everStrIssuedDateChanges =
        ever(strForm.getDateValues(ProfileDetailVars.kIssuedDate), (__) {
      if (checkStrSipDateInvalid("STR")) {
        strForm.formData[ProfileDetailVars.kExpiredDate]!.value = null;
      }
    });
    _everStrExpiredDateChanges =
        ever(strForm.getDateValues(ProfileDetailVars.kExpiredDate), (__) {
      if (checkStrSipDateInvalid("STR")) {
        strForm.formData[ProfileDetailVars.kIssuedDate]!.value = null;
      }
    });
    _everStrActiveChanges = ever(isStrActive, (cond) {
      if (!cond) {
        strForm.reset();
      }
    });
    _everSipIssuedDateChanges =
        ever(sipForm.getDateValues(ProfileDetailVars.kIssuedDate), (__) {
      if (checkStrSipDateInvalid("SIP")) {
        sipForm.formData[ProfileDetailVars.kExpiredDate]!.value = null;
      }
    });
    _everSipExpiredDateChanges =
        ever(sipForm.getDateValues(ProfileDetailVars.kExpiredDate), (__) {
      if (checkStrSipDateInvalid("SIP")) {
        sipForm.formData[ProfileDetailVars.kIssuedDate]!.value = null;
      }
    });
    _everSipActiveChanges = ever(isSipActive, (cond) {
      if (!cond) {
        sipForm.reset();
      }
    });
  }

  @override
  void onReady() {
    super.onReady();

    if (detailC.tabActive.value == ProfileDetailVars().tabs[0].value) {
      onLoadBioadataDetail();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[1].value) {
      onLoadAddressDetail();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[2].value) {
      onLoadEducationDetail();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[3].value) {
      onLoadCertificateDetail();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[4].value) {
      onLoadFamilyDetail();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[5].value) {
      onLoadStrSipDetail();
    }
  }

  @override
  void onClose() {
    _everDobChanges.dispose();
    _everAddressProvinceChanges.dispose();
    _everAddressCityChanges.dispose();
    _everAddressDistrictChanges.dispose();

    _everFamilyMemberStatusChanges.dispose();

    biodataForm.dispose();
    addressForm.dispose();

    certificateTraineForm.dispose();
    familyForm.dispose();
    educationForm.dispose();

    strForm.dispose();
    sipForm.dispose();
    _everStrIssuedDateChanges.dispose();
    _everStrExpiredDateChanges.dispose();
    _everSipIssuedDateChanges.dispose();
    _everSipExpiredDateChanges.dispose();
    _everStrActiveChanges.dispose();
    _everSipActiveChanges.dispose();

    _everCertificateEffectiveDateChanges.dispose();
    _everCertificateExpiredChanges.dispose();

    super.onClose();
  }

  bool checkStrSipDateInvalid(String type) {
    final startDate = type == 'STR'
        ? strForm.formData[ProfileDetailVars.kIssuedDate].value
        : sipForm.formData[ProfileDetailVars.kIssuedDate].value;
    final endDate = type == 'STR'
        ? strForm.formData[ProfileDetailVars.kExpiredDate].value
        : sipForm.formData[ProfileDetailVars.kExpiredDate].value;

    DateTime? firstDate = startDate != null
        ? DateTime(startDate.year, startDate.month, startDate.day)
        : null;

    DateTime? secondDate = endDate != null
        ? DateTime(endDate.year, endDate.month, endDate.day)
        : null;

    return (firstDate != null &&
        secondDate != null &&
        firstDate.isAfter(secondDate));
  }

  bool checkCertificateTrainingDateInvalid() {
    final startDate =
        certificateTraineForm.formData[ProfileDetailVars.kEffectiveDate].value;
    final endDate =
        certificateTraineForm.formData[ProfileDetailVars.kExpiryDate].value;

    DateTime? firstDate = startDate != null
        ? DateTime(startDate.year, startDate.month, startDate.day)
        : null;

    DateTime? secondDate = endDate != null
        ? DateTime(endDate.year, endDate.month, endDate.day)
        : null;

    return (firstDate != null &&
        secondDate != null &&
        firstDate.isAfter(secondDate));
  }

  void onLoadBioadataDetail() {
    final data = detailC.vars.value.biodata;
    id.value = data.id ?? '';
    biodataForm.getTextController(ProfileDetailVars.kEmployeNumb).text =
        data.employeeNumb ?? '';
    biodataForm.getTextController(ProfileDetailVars.kName).text =
        data.employeeName ?? '';
    biodataForm.getTextController(ProfileDetailVars.kAge).text = data.age ?? '';
    biodataForm.getTextController(ProfileDetailVars.kgender).text =
        data.gender ?? '';

    if (data.dob != null) {
      biodataForm.getDateValues(ProfileDetailVars.kDateofBirth).value =
          DateTime.parse(data.dob!);
    }

    if (data.placeOfBirthId != null && data.placeOfBirth != null) {
      biodataForm.getComboBoxValues(ProfileDetailVars.kPlaceOfBirth).value = [
        ComboBoxModel(value: data.placeOfBirthId!, label: data.placeOfBirth!)
      ];
    }

    if (data.laguageId != null && data.laguage != null) {
      biodataForm.getComboBoxValues(ProfileDetailVars.kLaguage).value = [
        ComboBoxModel(value: data.laguageId!, label: data.laguage!)
      ];
    }

    if (data.religionId != null && data.religion != null) {
      biodataForm.getComboBoxValues(ProfileDetailVars.kReligion).value = [
        ComboBoxModel(value: data.religionId!, label: data.religion!)
      ];
    }

    if (data.nationlityId != null && data.nationlity != null) {
      biodataForm.getComboBoxValues(ProfileDetailVars.kNationlity).value = [
        ComboBoxModel(value: data.nationlityId!, label: data.nationlity!)
      ];
    }

    if (data.raceId != null && data.race != null) {
      biodataForm.getComboBoxValues(ProfileDetailVars.kRace).value = [
        ComboBoxModel(value: data.raceId!, label: data.race!)
      ];
    }

    if (data.branchId != null && data.branch != null) {
      biodataForm.getComboBoxValues(ProfileDetailVars.kBranch).value = [
        ComboBoxModel(value: data.branchId!, label: data.branch!)
      ];
    }
  }

  void onLoadAddressDetail() {
    final data = detailC.vars.value.address;
    id.value = data.id ?? '';

    if (data.countryId != null && data.countryName != null) {
      addressForm.getComboBoxValues(ProfileDetailVars.kCountry).value = [
        ComboBoxModel(
            value: data.countryId!.toString(), label: data.countryName!)
      ];
    }

    if (data.provinceId != null && data.provinceName != null) {
      addressForm.getComboBoxValues(ProfileDetailVars.kProvicen).value = [
        ComboBoxModel(
            value: data.provinceId!.toString(), label: data.provinceName!)
      ];
    }

    if (data.cityId != null && data.cityName != null) {
      addressForm.getComboBoxValues(ProfileDetailVars.kCity).value = [
        ComboBoxModel(value: data.cityId!.toString(), label: data.cityName!)
      ];
    }

    if (data.districtId != null && data.districtName != null) {
      addressForm.getComboBoxValues(ProfileDetailVars.kDistrict).value = [
        ComboBoxModel(
            value: data.districtId!.toString(), label: data.districtName!)
      ];
    }

    if (data.subdistrictId != null && data.subdistrictName != null) {
      addressForm.getComboBoxValues(ProfileDetailVars.kSubDistrict).value = [
        ComboBoxModel(
            value: data.subdistrictId!.toString(), label: data.subdistrictName!)
      ];
    }

    addressForm.getTextController(ProfileDetailVars.kAddress).text =
        data.streetAddress ?? '';
    addressForm.getTextController(ProfileDetailVars.kRt).text = data.rt ?? '';
    addressForm.getTextController(ProfileDetailVars.kRw).text = data.rw ?? '';
    addressForm.getTextController(ProfileDetailVars.kPostCode).text =
        data.postcode ?? '';
  }

  void onLoadEducationDetail() {
    final data = detailC.vars.value.education;
    id.value = (data?.id ?? '').toString();

    if (data?.educationLevel != null) {
      educationForm.getComboBoxValues(ProfileDetailVars.kEducationLevel).value =
          [
        ComboBoxModel(value: data!.educationLevel!, label: data.educationLevel!)
      ];
    }

    if (data?.universityID != null && data?.universityName != null) {
      educationForm.getComboBoxValues(ProfileDetailVars.kUniversityID).value = [
        ComboBoxModel(
            value: data!.universityID!.toString(), label: data.universityName!)
      ];
    }
    if (data?.fileID != null &&
        data?.fileName != null &&
        data?.fileUrl != null) {
      educationForm.formData[ProfileDetailVars.kCertificatePictureID]!.value = [
        InputFilesModel(
          value: data!.fileID!.toString(),
          label: data.fileName!,
          url: data.fileUrl!,
        )
      ];
    }

    educationForm.getTextController(ProfileDetailVars.kMajor).text =
        data?.major ?? '';
    educationForm.getTextController(ProfileDetailVars.kGraduationYear).text =
        data?.graduationYear ?? '';
  }

  void onLoadCertificateDetail() {
    id.value = detailC.vars.value.biodata.id ?? '0';

    if (queryParams['id'] == null) return;

    final bool isCertificate = queryParams['type'] == 'certificate';
    final String nameType = isCertificate ? 'Sertifikat' : 'Pelatihan';

    final certificateRefs = detailC.vars.value.certificates;
    final trainingRefs = detailC.vars.value.trainings;

    final CertificateTraineModel? data = (isCertificate
            ? certificateRefs
            : trainingRefs)
        .firstWhereOrNull((e) => e.licenseID == int.parse(queryParams['id']!));

// TODO: SHOW MESSAGE DATA NOT FOUND
    if (data == null) {
      return;
    }

    certificateTraineForm
        .getTextController(ProfileDetailVars.kLicenseNumber)
        .text = data.licenseNumber;
    certificateTraineName.value = data.licenseNumber;
    certificateTraineForm
        .getTextController(ProfileDetailVars.kLicenseName)
        .text = data.licenseName;
    certificateTraineNumb.value = data.licenseName;
    certificateTraineForm
        .getComboBoxValues(ProfileDetailVars.kTypeCertificateTraine)
        .value = [ComboBoxModel(value: nameType, label: nameType)];

    certificateTraineForm
        .getDateValues(ProfileDetailVars.kEffectiveDate)
        .value = data.effectiveDate;

    certificateTraineForm.getDateValues(ProfileDetailVars.kExpiryDate).value =
        data.expiryDate;

    if (data.fileId != null && data.fileUrl != null && data.fileSrc != null) {
      certificateTraineForm.formData[ProfileDetailVars.kFileId]!.value = [
        InputFilesModel(
          value: data.fileId!.toString(),
          label: data.fileSrc!,
          url: data.fileUrl!,
        )
      ];
    }

    Logger().error([data.fileId, data.fileSrc]);
  }

  void onLoadFamilyDetail() {
    id.value = detailC.vars.value.biodata.id ?? '0';

    if (queryParams['id'] == null) return;

    final refs = detailC.vars.value.families;

    final data = refs.firstWhereOrNull(
        (e) => e.employeeFamilyID == int.parse(queryParams['id']!));

// TODO: SHOW MESSAGE DATA NOT FOUND
    if (data == null) {
      return;
    }

    familyForm.getTextController(ProfileDetailVars.kNik).text = data.nik;
    familyForm.getTextController(ProfileDetailVars.kFamilyName).text =
        data.familyName;
    familyForm.getTextController(ProfileDetailVars.kChildNumber).text =
        data.childNumber.toString();
    familyForm.getTextController(ProfileDetailVars.kOccupation).text =
        data.occupation;

    familyForm.getDateValues(ProfileDetailVars.kDateOfBirth).value =
        DateTime.parse(data.dateOfBirth);

    familyForm.getComboBoxValues(ProfileDetailVars.kMemberStatus).value = [
      ComboBoxModel(value: data.memberStatus, label: data.memberStatus)
    ];

    familyForm.getComboBoxValues(ProfileDetailVars.kMaritalStatus).value = [
      ComboBoxModel(value: data.maritalStatus, label: data.maritalStatus)
    ];
  }

  void onLoadStrSipDetail() {
    id.value = (detailC.vars.value.str?.userId ?? '0').toString();

    final strRefs = detailC.vars.value.str;
    final sipRefs = detailC.vars.value.sip;

    isStrFilled.value = strRefs?.permitID != null;
    isSipFilled.value = sipRefs?.permitID != null;

// START STR
    if (strRefs?.permitDocumentID != null &&
        strRefs?.permitDocumentName != null &&
        strRefs?.permitDocumentUrl != null) {
      strForm.formData[ProfileDetailVars.kPermitDocumentID]!.value = [
        InputFilesModel(
          value: strRefs!.permitDocumentID!.toString(),
          label: strRefs.permitDocumentName!,
          url: strRefs.permitDocumentUrl!,
        )
      ];
    }
    strForm.getTextController(ProfileDetailVars.kPermitNumber).text =
        strRefs?.permitNumber ?? '';

    strForm.getDateValues(ProfileDetailVars.kIssuedDate).value =
        strRefs?.issuedDate;
    strForm.getDateValues(ProfileDetailVars.kExpiredDate).value =
        strRefs?.expiredDate;
// END STR

// START SIP
    if (sipRefs?.permitDocumentID != null &&
        sipRefs?.permitDocumentName != null &&
        sipRefs?.permitDocumentUrl != null) {
      sipForm.formData[ProfileDetailVars.kPermitDocumentID]!.value = [
        InputFilesModel(
          value: sipRefs!.permitDocumentID!.toString(),
          label: sipRefs.permitDocumentName!,
          url: sipRefs.permitDocumentUrl!,
        )
      ];
    }

    sipForm.getTextController(ProfileDetailVars.kPermitNumber).text =
        sipRefs?.permitNumber ?? '';

    sipForm.getDateValues(ProfileDetailVars.kIssuedDate).value =
        sipRefs?.issuedDate;
    sipForm.getDateValues(ProfileDetailVars.kExpiredDate).value =
        sipRefs?.expiredDate;

// END SIP
  }

  Future<List> fetchCities({String? q, bool withProvince = true}) async {
    final provinceVal =
        addressForm.getComboBoxValues(ProfileDetailVars.kProvicen);
    final fetch = await gql.run(
      MCityQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          ...(q == null
              ? {}
              : {
                  "kota_nama": {"iLike": "%$q%"},
                }),
          "kota_aktif": {"eq": "y"},
          ...(withProvince
              ? {
                  "m_propinsi_id": {
                    "eq": provinceVal.isEmpty
                        ? 0
                        : int.parse(provinceVal[0].value),
                  },
                }
              : {})
        },
        'sorting': [
          {"field": "kota_nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchDistricts(String q) async {
    final cityVal = addressForm.getComboBoxValues(ProfileDetailVars.kCity);
    final fetch = await gql.run(
      MDistrictQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "kecamatan_nama": {"iLike": "%$q%"},
          "kecamatan_aktif": {"eq": "y"},
          "m_kota_id": {
            "eq": cityVal.isEmpty ? 0 : int.parse(cityVal[0].value),
          },
        },
        'sorting': [
          {"field": "kecamatan_nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchSubDistricts(String q) async {
    final districtVal =
        addressForm.getComboBoxValues(ProfileDetailVars.kDistrict);
    final fetch = await gql.run(
      MSubDistrictQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "kelurahan_nama": {"iLike": "%$q%"},
          "kelurahan_aktif": {"eq": "y"},
          "m_kecamatan_id": {
            "eq": districtVal.isEmpty ? 0 : int.parse(districtVal[0].value),
          },
        },
        'sorting': [
          {"field": "kelurahan_nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchCountries(String q) async {
    final fetch = await gql.run(
      MCountryQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "negara_nama": {"iLike": "%$q%"},
          "negara_aktif": {"eq": "y"}
        },
        'sorting': [
          {"field": "negara_nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchProvinces(String q) async {
    final fetch = await gql.run(
      MProvinceQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "propinsi_nama": {"iLike": "%$q%"},
          "propinsi_aktif": {"eq": "y"}
        },
        'sorting': [
          {"field": "propinsi_nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchReligions(String q) async {
    final fetch = await gql.run(
      MReligionQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "agama_nama": {"iLike": "%$q%"},
          "agama_aktif": {"eq": "y"}
        },
        'sorting': [
          {"field": "agama_nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchRaces(String q) async {
    final fetch = await gql.run(
      MRaceQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "suku_nama": {"iLike": "%$q%"},
          "suku_aktif": {"eq": "y"}
        },
        'sorting': [
          {"field": "suku_nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchBranches(String q) async {
    final fetch = await gql.run(
      MBranchQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "nama": {"iLike": "%$q%"},
          "isActive": {"is": true}
        },
        'sorting': [
          {"field": "nama", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  Future<List> fetchUniversities(String q) async {
    final fetch = await gql.run(
      MUniversityQuery.list,
      showQuery: true,
      isMutate: false,
      variables: {
        'filter': {
          "name": {"iLike": "%$q%"},
          "isActive": {"is": true}
        },
        'paging': {"limit": 50},
        'sort': [
          {"field": "name", "direction": "ASC"}
        ],
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  void calculateAge(DateTime dateOfBirth) {
    final today = DateTime.now();

    // HANDLE: age > today
    if (dateOfBirth.isAfter(today)) {
      biodataForm.getTextController(ProfileDetailVars.kAge).text =
          '0 tahun 0 bulan 0 hari';
      biodataForm.getDateValues(ProfileDetailVars.kDateofBirth).value =
          dateOfBirth;
      return;
    }

    final age = _calculateDiff(dateOfBirth, today);

    biodataForm.getTextController(ProfileDetailVars.kAge).text =
        '${age['years']} tahun ${age['months']} bulan ${age['days']} hari';
    biodataForm.getDateValues(ProfileDetailVars.kDateofBirth).value =
        dateOfBirth;
  }

  Map<String, int> _calculateDiff(DateTime startDate, DateTime endDate) {
    int years = endDate.year - startDate.year;
    int months = endDate.month - startDate.month;
    int days = endDate.day - startDate.day;

    if (days < 0) {
      months -= 1;
      days += DateTime(endDate.year, endDate.month, 0).day;
    }

    if (months < 0) {
      years -= 1;
      months += 12;
    }

    return {'years': years, 'months': months, 'days': days};
  }

  Future<void> onSubmit() async {
    if (isLoading.value) return;

    closeKeyboard();

    if (detailC.tabActive.value == ProfileDetailVars().tabs[0].value) {
      onSubmitProfile();
    }

    if (detailC.tabActive.value == ProfileDetailVars().tabs[1].value) {
      onSubmitAddress();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[2].value) {
      onSubmitEducation();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[3].value) {
      onSubmitCertificateTraine();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[4].value) {
      onSubmitFamily();
    }
    if (detailC.tabActive.value == ProfileDetailVars().tabs[5].value) {
      onSubmitStrSip();
    }
  }

  Future<void> onSubmitProfile() async {
    try {
      if (!biodataForm.isValidateValid()) return;

      isLoading.value = true;

      await Future.delayed(const Duration(milliseconds: 250));

      final data = biodataForm.getValues();

      final vars = {
        ProfileDetailVars.kEmployeNumb: data[ProfileDetailVars.kEmployeNumb],
        ProfileDetailVars.kName: data[ProfileDetailVars.kName],
        ProfileDetailVars.kPlaceOfBirth:
            int.parse(data[ProfileDetailVars.kPlaceOfBirth]),
        ProfileDetailVars.kDateofBirth: data[ProfileDetailVars.kDateofBirth],
        ProfileDetailVars.kLaguage: data[ProfileDetailVars.kLaguage],
        ProfileDetailVars.kReligion:
            int.parse(data[ProfileDetailVars.kReligion]),
        ProfileDetailVars.kNationlity: data[ProfileDetailVars.kNationlity],
        ProfileDetailVars.kRace: data[ProfileDetailVars.kRace],
        ProfileDetailVars.kBranch: int.parse(data[ProfileDetailVars.kBranch]),
        ProfileDetailVars.kgender:
            data[ProfileDetailVars.kgender] == 'Laki-laki' ? 'L' : 'P',
      };

      detailC.authC.updateProfile(name: data[ProfileDetailVars.kName]);

      await gql.run(
        ProfileQuery.updateSpesificData,
        variables: {
          'input': {'id': int.parse(id.value), 'update': vars}
        },
        isMutate: true,
        showQuery: true,
        useToken: true,
      );

      isLoading.value = false;

      await Future.delayed(const Duration(milliseconds: 250));

      detailC.onLoad();
      Get.back();
    } catch (e) {
      isLoading.value = false;

      Logger().error(e);
    }
  }

  Future<void> onSubmitAddress() async {
    try {
      if (!addressForm.isValidateValid()) return;

      isLoading.value = true;

      await Future.delayed(const Duration(milliseconds: 250));

      final data = addressForm.getValues();

      final kCountry = ProfileDetailVars.kCountry;
      final kProvicen = ProfileDetailVars.kProvicen;
      final kCity = ProfileDetailVars.kCity;
      final kDistrict = ProfileDetailVars.kDistrict;
      final kSubDistrict = ProfileDetailVars.kSubDistrict;
      final kAddress = ProfileDetailVars.kAddress;
      final kRt = ProfileDetailVars.kRt;
      final kRw = ProfileDetailVars.kRw;
      final kPostCode = ProfileDetailVars.kPostCode;

      final vars = {
        kCountry: int.parse(data[kCountry]),
        kProvicen: int.parse(data[kProvicen]),
        kCity: int.parse(data[kCity]),
        kDistrict: int.parse(data[kDistrict]),
        kSubDistrict: int.parse(data[kSubDistrict]),
        kAddress: data[kAddress],
        kRt: data[kRt],
        kRw: data[kRw],
        kPostCode: data[kPostCode],
      };

      await gql.run(
        ProfileQuery.updateSpesificData,
        variables: {
          'input': {'id': int.parse(id.value), 'update': vars}
        },
        isMutate: true,
        showQuery: true,
        useToken: true,
      );

      detailC.onLoad();
      await Future.delayed(const Duration(milliseconds: 150));
      isLoading.value = false;
      Get.back();
    } catch (e) {
      isLoading.value = false;

      Logger().error(e);
    }
  }

  Future<void> onSubmitEducation() async {
    try {
      if (!educationForm.isValidateValid()) {
        return;
      }

      isLoading.value = true;

      await Future.delayed(const Duration(milliseconds: 250));

      id.value = detailC.vars.value.education?.id.toString() ?? '0';

      final data = educationForm.getValues();

      final String kCertificatePictureID =
          ProfileDetailVars.kCertificatePictureID;
      final String kEducationID = ProfileDetailVars.kEducationID;
      final String kEducationLevel = ProfileDetailVars.kEducationLevel;
      final String kGraduationYear = ProfileDetailVars.kGraduationYear;
      final String kInstitution = ProfileDetailVars.kInstitution;
      final String kLastEducation = ProfileDetailVars.kLastEducation;
      final String kMajor = ProfileDetailVars.kMajor;
      final String kUniversityID = ProfileDetailVars.kUniversityID;

      final fetchRefs = await gql.run(
        ProfileQuery.educationAllDetails,
      );

      List<dynamic> refs = [];
      if (fetchRefs != null) {
        final Map<String, dynamic> response = fetchRefs;

        refs = response['pegawai']?['educations'] ?? [];
      }

      final vars = {
        'educations': [
          ...refs
              .where((element) =>
                  element['pegawaipendidikan_id']?.toString() !=
                  detailC.vars.value.education?.educationID?.toString())
              .map((education) => {
                    kCertificatePictureID:
                        education['pegawaipendidikan_ijazah_file_id'] != null
                            ? int.parse(
                                education['pegawaipendidikan_ijazah_file_id']
                                    .toString())
                            : null,
                    ...(education['pegawaipendidikan_id'] != null
                        ? {
                            kEducationID: int.parse(
                                education['pegawaipendidikan_id'].toString())
                          }
                        : {}),
                    kEducationLevel: education['pegawaipendidikan_jenjang'],
                    kGraduationYear: education['pegawaipendidikan_tahun_lulus'],
                    kInstitution: education['pegawaipendidikan_lembaga'],
                    kLastEducation: false,
                    kMajor: education['pegawaipendidikan_nama_jurusan'],
                    kUniversityID: education['university']?['id'] != null
                        ? int.parse(education['university']['id'].toString())
                        : null
                  }),
          {
            kCertificatePictureID:
                (data[kCertificatePictureID] ?? []).length == 0
                    ? detailC.vars.value.education?.fileID
                    : int.parse(data[kCertificatePictureID][0].toString()),
            kEducationID: detailC.vars.value.education?.educationID,
            kEducationLevel: data[kEducationLevel],
            kGraduationYear: data[kGraduationYear],
            kInstitution:
                educationForm.getComboBoxValues(kUniversityID)[0].label,
            kLastEducation: true,
            kMajor: data[kMajor],
            kUniversityID: int.parse(data[kUniversityID].toString())
          }
        ]
      };

      await gql.run(
        ProfileQuery.updateSpesificData,
        variables: {
          'input': {'id': int.parse(id.value), 'update': vars}
        },
        isMutate: true,
        showQuery: true,
        useToken: true,
      );

      detailC.onLoad();
      await Future.delayed(const Duration(milliseconds: 150));
      isLoading.value = false;
      Get.back();
    } catch (e) {
      isLoading.value = false;

      Logger().error(e);
    }
  }

  Future<void> onSubmitCertificateTraine() async {
    try {
      if (!certificateTraineForm.isValidateValid()) return;

      isLoading.value = true;

      await Future.delayed(const Duration(milliseconds: 250));

      final data = certificateTraineForm.getValues();

      final kTypeCertificateTraine = ProfileDetailVars.kTypeCertificateTraine;
      final kLicenseNumber = ProfileDetailVars.kLicenseNumber;
      final kLicenseName = ProfileDetailVars.kLicenseName;
      final kEffectiveDate = ProfileDetailVars.kEffectiveDate;
      final kExpiryDate = ProfileDetailVars.kExpiryDate;
      final kFileId = ProfileDetailVars.kFileId;
      final bool isCertificate = 'certificate' == queryParams['type'];
      final bool isSetCertificate =
          'Sertifikat' == data[kTypeCertificateTraine];

      final updateData = CertificateTraineModel(
        licenseID:
            isCertificate == isSetCertificate && queryParams['id'] != null
                ? int.parse(queryParams['id']!)
                : null,
        fileId: (data[kFileId] ?? []).length > 0
            ? int.parse(data[kFileId][0].toString())
            : null,
        licenseNumber: data[kLicenseNumber],
        licenseName: data[kLicenseName],
        effectiveDate:
            certificateTraineForm.getDateValues(kEffectiveDate).value!,
        expiryDate: certificateTraineForm.getDateValues(kExpiryDate).value!,
      );

      final certificateRefs = detailC.vars.value.certificates
          .where((ref) =>
              !(ref.licenseID.toString() == queryParams['id'].toString() &&
                  isCertificate))
          .map<Map<String, dynamic>>((dt) => dt.toCertificateMap())
          .toList();

      final trainingRefs = detailC.vars.value.trainings
          .where((ref) =>
              !(ref.licenseID.toString() == queryParams['id'].toString() &&
                  !isCertificate))
          .map<Map<String, dynamic>>((dt) => dt.toTraineMap())
          .toList();

      final vars = {
        'licenses': [
          ...certificateRefs,
          ...(isSetCertificate ? [updateData.toCertificateMap()] : [])
        ],
        'trainings': [
          ...trainingRefs,
          ...(!isSetCertificate ? [updateData.toTraineMap()] : [])
        ],
      };

      await gql.run(
        ProfileQuery.updateSpesificData,
        variables: {
          'input': {'id': int.parse(id.value), 'update': vars}
        },
        isMutate: true,
        showQuery: true,
        useToken: true,
      );

      detailC.onLoad();
      await Future.delayed(const Duration(milliseconds: 150));
      isLoading.value = false;
      Get.back();
      if (queryParams['id'] != null) {
        Get.back();
      }
    } catch (e) {
      isLoading.value = false;

      Logger().error(e);
    }
  }

  Future<void> onSubmitFamily() async {
    try {
      if (!familyForm.isValidateValid()) return;

      isLoading.value = true;

      await Future.delayed(const Duration(milliseconds: 250));

      final data = familyForm.getValues();

      final kChildNumber = ProfileDetailVars.kChildNumber;
      final kDateOfBirth = ProfileDetailVars.kDateOfBirth;
      final kMaritalStatus = ProfileDetailVars.kMaritalStatus;
      final kMemberStatus = ProfileDetailVars.kMemberStatus;
      final kFamilyName = ProfileDetailVars.kFamilyName;
      final kNik = ProfileDetailVars.kNik;
      final kOccupation = ProfileDetailVars.kOccupation;

      final currData = detailC.vars.value.families
          .where((dt) =>
              queryParams['id'] != null ||
              dt.employeeFamilyID != int.parse(queryParams['id'] ?? '0'))
          .map((e) => e.toJson())
          .toList();

      final updateData = FamilyModel(
        childNumber:
            data[kChildNumber] != '' ? int.parse(data[kChildNumber]) : null,
        dateOfBirth: data[kDateOfBirth],
        maritalStatus: data[kMaritalStatus],
        memberStatus: data[kMemberStatus],
        familyName: data[kFamilyName],
        nik: data[kNik],
        occupation: data[kOccupation],
        employeeFamilyID:
            queryParams['id'] != null ? int.parse(queryParams['id']!) : null,
      );

      final vars = {
        'families': [...currData, updateData.toJson()],
      };

      Logger().info({'id': (id.value), 'update': vars});

      await gql.run(
        ProfileQuery.updateSpesificData,
        variables: {
          'input': {'id': int.parse(id.value), 'update': vars}
        },
        isMutate: true,
        showQuery: true,
        useToken: true,
      );

      detailC.onLoad();
      await Future.delayed(const Duration(milliseconds: 150));
      isLoading.value = false;
      Get.back();
    } catch (e) {
      isLoading.value = false;

      Logger().error(e);
    }
  }

  Future<void> onSubmitStrSip() async {
    try {
      final bool strValid = strForm.isValidateValid();
      final bool sipValid = sipForm.isValidateValid();
      if (!sipValid || !strValid) {
        return;
      }

      if (!isStrActive.value && !isSipActive.value) {
        dialogC.add(DialogMessageModel(
          message: 'Harap isi minimal salah satu STR atau SIP',
          title: 'Simpan Gagal',
          typeMsg: DialogMessageType.error,
          iconSvgPath: Assets.dialogRemove,
        ));
        return;
      }

      isLoading.value = true;

      await Future.delayed(const Duration(milliseconds: 250));

      final strData = strForm.getValues();
      final sipData = sipForm.getValues();

      final kExpiredDate = ProfileDetailVars.kExpiredDate;
      final kIssuedDate = ProfileDetailVars.kIssuedDate;
      final kPermitDocumentID = ProfileDetailVars.kPermitDocumentID;
      final kPermitID = ProfileDetailVars.kPermitID;
      final kPermitNumber = ProfileDetailVars.kPermitNumber;
      final kType = ProfileDetailVars.kType;

      final fetchRefs = await gql.run(
        ProfileQuery.strSipDetails,
      );

      List<dynamic> refs = [];
      if (fetchRefs != null) {
        final Map<String, dynamic> response = fetchRefs;

        refs = response['pegawai']?['permits'] ?? [];
      }

      final vars = {
        'permits': [
          ...refs.where((e) {
            final str = isStrActive.value &&
                detailC.vars.value.str?.permitID ==
                    int.parse(e['id'].toString()) &&
                e[kType]?.toUpperCase() == 'STR';
            final sip = isSipActive.value &&
                detailC.vars.value.sip?.permitID ==
                    int.parse(e['id'].toString()) &&
                e[kType]?.toUpperCase() == 'SIP';

            return !str && !sip;
          }).map((e) {
            final Map<String, dynamic> doc = e['permitDocument'] ?? {};

            return {
              kExpiredDate: e[kExpiredDate],
              kIssuedDate: e[kIssuedDate],
              kPermitDocumentID:
                  doc['id'] != null ? int.parse(doc['id'].toString()) : null,
              kPermitID: e['id'] != null ? int.parse(e['id'].toString()) : null,
              kPermitNumber: e[kPermitNumber],
              kType: e[kType],
            };
          }),
          ...(isStrActive.value
              ? [
                  {
                    kExpiredDate: strData[kExpiredDate],
                    kIssuedDate: strData[kIssuedDate],
                    kPermitDocumentID: (strData[kPermitDocumentID] ?? [])
                                .length ==
                            0
                        ? detailC.vars.value.str?.permitDocumentID
                        : int.parse(strData[kPermitDocumentID][0].toString()),
                    kPermitID: strData[kPermitID] != null
                        ? int.parse(strData[kPermitID])
                        : null,
                    kPermitNumber: strData[kPermitNumber],
                    kType: 'STR',
                  }
                ]
              : []),
          ...(isSipActive.value
              ? [
                  {
                    kExpiredDate: sipData[kExpiredDate],
                    kIssuedDate: sipData[kIssuedDate],
                    kPermitDocumentID: (sipData[kPermitDocumentID] ?? [])
                                .length ==
                            0
                        ? detailC.vars.value.sip?.permitDocumentID
                        : int.parse(sipData[kPermitDocumentID][0].toString()),
                    kPermitID: sipData[kPermitID] != null
                        ? int.parse(sipData[kPermitID])
                        : null,
                    kPermitNumber: sipData[kPermitNumber],
                    kType: 'SIP',
                  }
                ]
              : []),
        ],
      };

      await gql.run(
        ProfileQuery.updateSpesificData,
        variables: {
          'input': {'id': int.parse(id.value), 'update': vars}
        },
        isMutate: true,
        showQuery: true,
        useToken: true,
      );

      detailC.onLoad();
      await Future.delayed(const Duration(milliseconds: 150));
      isLoading.value = false;
      Get.back();
    } catch (e, i) {
      isLoading.value = false;

      Logger().error({e, i});
    }
  }
}
