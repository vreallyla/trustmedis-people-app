class FamilyModel {
  final int? childNumber;
  final String dateOfBirth;
  final int? employeeFamilyID;
  final String maritalStatus;
  final String memberStatus;
  final String familyName;
  final String nik;
  final String occupation;

  FamilyModel({
    this.childNumber,
    required this.dateOfBirth,
    this.employeeFamilyID,
    required this.maritalStatus,
    required this.memberStatus,
    required this.familyName,
    required this.nik,
    required this.occupation,
  });

  Map<String, dynamic> toJson() {
    return {
      'childNumber': childNumber,
      'dateOfBirth': dateOfBirth,
      'employeeFamilyID': employeeFamilyID,
      'maritalStatus': maritalStatus,
      'memberStatus': memberStatus,
      'name': familyName,
      'nik': nik,
      'occupation': occupation,
    };
  }
}
