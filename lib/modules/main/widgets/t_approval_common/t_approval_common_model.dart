class TApprovalCommongModel {
  TApprovalCommongModel({
    required this.name,
    required this.role,
    required this.status,
    required this.photoUrl,
    this.comment,
  });

  final String name;
  final String role;
  final String status;
  final String photoUrl;
  final String? comment;
}
