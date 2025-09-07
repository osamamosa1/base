// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class StockGridItemEntity extends Equatable {
  final int? id;
  final String? bookImage;
  final String? bookName;
  final int? availableInStock;
  final double? price;
  const StockGridItemEntity({
    this.id,
    this.bookImage,
    this.bookName,
    this.availableInStock,
    this.price,
  });

  @override
  List<Object?> get props => [id,bookImage, bookName, availableInStock,price];
}
