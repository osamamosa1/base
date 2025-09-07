// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
import 'package:equatable/equatable.dart';

class SalesRecipeEntity extends Equatable {
  final int? recipeNumber;
  
  final String? recipeStatus;
  final String? recipeDate;
  final String? recipeTime;
  final List<Book>? products;
  const SalesRecipeEntity({
    this.recipeNumber,
    
    this.recipeStatus,
    this.recipeDate,
    this.recipeTime,
   this.products,
  });
  @override
  List<Object?> get props => [recipeNumber,recipeStatus,recipeDate,recipeTime,products];
}

class Book extends Equatable {
  final String? bookName;
  final String? bookImage;
  final int? qantity;
  final double? price;
  const Book({
    this.bookName,
    this.bookImage,
    this.qantity,
    this.price,
  });

  @override
  List<Object?> get props => [bookName,bookImage,qantity,price];
}
