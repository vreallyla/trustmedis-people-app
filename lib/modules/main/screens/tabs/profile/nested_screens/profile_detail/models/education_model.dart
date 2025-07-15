class EducationModel {
  final int? fileID;
  final String? fileUrl;
  final String? fileName;
  final int? educationID;
  final String? educationLevel;
  final String? graduationYear;
  final String? institution;
  final String? major;
  final int? universityID;
  final String? universityName;
  final int id;

  EducationModel({
    this.fileID,
    this.fileUrl,
    this.fileName,
    this.educationID,
    this.educationLevel,
    this.graduationYear,
    this.institution,
    this.major,
    required this.id,
    this.universityID,
    this.universityName,
  });

  Map<String, dynamic> toMap() {
    return {
      'fileID': fileID,
      'educationID': educationID,
      'educationLevel': educationLevel,
      'graduationYear': graduationYear,
      'institution': institution,
      'major': major,
      'lastEducation': true,
      'universityID': universityID,
    };
  }
}
