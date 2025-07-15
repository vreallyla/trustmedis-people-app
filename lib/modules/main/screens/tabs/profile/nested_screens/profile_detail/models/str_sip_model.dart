class StrSipModel {
  final int? userId;
  final DateTime? expiredDate;
  final DateTime? issuedDate;
  final int? permitDocumentID;
  final String? permitDocumentName;
  final String? permitDocumentUrl;
  final int? permitID;
  final String? permitNumber;
  final String? type;

  StrSipModel({
    this.userId,
    this.expiredDate,
    this.issuedDate,
    this.permitDocumentID,
    this.permitDocumentName,
    this.permitDocumentUrl,
    this.permitID,
    this.permitNumber,
    this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'expiredDate': expiredDate,
      'issuedDate': issuedDate,
      'permitDocumentID': permitDocumentID,
      'permitID': permitID,
      'permitNumber': permitNumber,
      'type': type,
    };
  }
}
