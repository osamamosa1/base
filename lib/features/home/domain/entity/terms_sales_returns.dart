import 'package:equatable/equatable.dart';

class TermsSalesReturnsEntity extends Equatable {
  final double? totalSold;
  final double? returnPercentage;
  final String? status;

  const TermsSalesReturnsEntity({
     this.totalSold,
     this.returnPercentage,
     this.status,
  });


  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'total_sold': totalSold,
      'return_percentage': returnPercentage,
      'status': status,
    };
  }

  @override
  List<Object?> get props => [totalSold, returnPercentage, status];
}
