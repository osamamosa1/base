import 'package:equatable/equatable.dart';

class VendorSalesReturnsEntity extends Equatable {
  final int? id;
  final String? code;
  final String? date;
  final String? time;
  final List<VendorSalesReturnsItem>? items;

  const VendorSalesReturnsEntity({
    this.id,
    this.code,
    this.date,
    this.time,
    this.items,
  });

  @override
  List<Object?> get props => [
        id,
        code,
        date,
        time,
        items,
      ];
}

class VendorSalesReturnsItem extends Equatable {
  final String? itemId;
  final String? itemName;
  final String? photo;
  final String? quantity;

  const VendorSalesReturnsItem({
    this.itemId,
    this.itemName,
    this.photo,
    this.quantity,
  });

  @override
  List<Object?> get props => [
        itemId,
        itemName,
        quantity,
      ];
}
