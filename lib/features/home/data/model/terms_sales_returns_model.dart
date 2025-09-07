import '/features/home/domain/entity/terms_sales_returns.dart';

class TermsSalesReturnsRespModel extends TermsSalesReturnsEntity {
  const TermsSalesReturnsRespModel({
    super.totalSold,
    super.returnPercentage,
    super.status,
  });

  // From JSON
  factory TermsSalesReturnsRespModel.fromJson(Map<String, dynamic> json) {
    return TermsSalesReturnsRespModel(
      totalSold: (json['total_sold'] as num?)?.toDouble(),
      returnPercentage: (json['return_percentage'] as num?)?.toDouble(),
      status: json['status'],
    );
  }

  // To JSON
  @override
  Map<String, dynamic> toJson() {
    return {
      'total_sold': totalSold,
      'return_percentage': returnPercentage,
      'status': status,
    };
  }
}
