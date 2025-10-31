enum CardApproverStatus {
  approved,
  rejected,
  pending,
  cancelled,
}

class CardApproverModel {
  final String name;
  final String? imageUrl;
  final String position;
  final CardApproverStatus status;
  final String? description;

  CardApproverModel({
    required this.name,
    this.imageUrl,
    required this.position,
    required this.status,
    this.description,
  });

  static CardApproverStatus setStatus(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return CardApproverStatus.approved;
      case 'rejected':
        return CardApproverStatus.rejected;
      case 'cancelled':
        return CardApproverStatus.cancelled;
      default:
        return CardApproverStatus.pending;
    }
  }
}
