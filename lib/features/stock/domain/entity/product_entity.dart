import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int? id;
  final String? itemId;
  final String? itemName;
  final num? itemPrice;
  final String? photo;
  final String? quantity;
  final num? availableQuantity;
  final String? total;

  const ProductEntity({
    this.id,
    this.itemId,
    this.itemName,
    this.itemPrice,
    this.quantity,
    this.photo,
    this.availableQuantity,
    this.total,
  });

  @override
  List<Object?> get props => [
        id,
        itemId,
        itemName,
        itemPrice,
        quantity,
        photo,
        availableQuantity,
        total,
      ];
}
