import '/core/base_classes/base_list_response.dart';
import '/features/stock/domain/entity/product_entity.dart';

class ProductsRespModel extends BaseListResponse {
  const ProductsRespModel({super.data, super.status});
  factory ProductsRespModel.fromJson(Map<String, dynamic> json) {
    return ProductsRespModel(
      data: json["data"] == null
          ? []
          : List<ProductModel>.from(
              json["data"]!.map((x) => ProductModel.fromJson(x)),
            ),
      status: json['status'],
    );
  }
  Map<String, dynamic> toJson() {
    return {'data': data == null ? [] : data ?? [], 'status': status};
  }
}

class ProductModel extends ProductEntity {
  const ProductModel({
    super.id,
    super.itemId,
    super.itemName,
    super.itemPrice,
    super.quantity,
    super.photo,
    super.availableQuantity,
    super.total,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? int.tryParse(json['item_id']),
      itemId: json['item_id'],
      itemName: json['item_name'],
      itemPrice: num.parse(json['item_price'] ?? '0'),
      quantity: json['quantity'],
      photo: json['photo'],
      availableQuantity: num.parse(json['available_quantity'] ?? "0"),
      total: json['total']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'item_id': itemId,
    'item_name': itemName,
    'item_price': itemPrice,
    'quantity': quantity,
    'photo': photo,
    'available_quantity': availableQuantity,
    'total': total,
  };
}
