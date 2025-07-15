import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';

class CertificateTraineModel {
  final int? licenseID;
  final int? fileId;
  final String licenseNumber;
  final String licenseName;
  final DateTime effectiveDate;
  final DateTime expiryDate;
  final String? fileUrl;
  final String? fileSrc;

  CertificateTraineModel({
    this.licenseID,
    required this.licenseNumber,
    required this.licenseName,
    required this.effectiveDate,
    required this.expiryDate,
    this.fileId,
    this.fileUrl,
    this.fileSrc,
  });

  Map<String, dynamic> toCertificateMap() {
    return {
      'licenseID': licenseID,
      'licenseNumber': licenseNumber,
      'licenseName': licenseName,
      'effectiveDate': dateParseToYmd(effectiveDate),
      'expiryDate': dateParseToYmd(expiryDate),
      'fileId': fileId,
    };
  }

  Map<String, dynamic> toTraineMap() {
    return {
      'trainingID': licenseID,
      'trainingNumber': licenseNumber,
      'trainingName': licenseName,
      'effectiveDate': dateParseToYmd(effectiveDate),
      'expiryDate': dateParseToYmd(expiryDate),
      'fileId': fileId,
    };
  }
}
