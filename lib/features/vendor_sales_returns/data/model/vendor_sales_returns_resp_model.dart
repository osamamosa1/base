import '/core/base_classes/base_list_response.dart';
import '/features/vendor_sales_returns/domain/entity/sales_returns_invoices_entity.dart';

class VendorSalesReturnsRespModel extends BaseListResponse {
  const VendorSalesReturnsRespModel({super.data, super.status});

  factory VendorSalesReturnsRespModel.fromJson(Map<String, dynamic> json) {
    return VendorSalesReturnsRespModel(
      data: json['data'] == null
          ? []
          : List<VendorSalesReturnsModel>.from(
              json['data'].map(
                (item) => VendorSalesReturnsModel.fromJson(item),
              ),
            ),
      status: json['status'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((item) => item.toJson()).toList(),
      'status': status,
    };
  }
}

class VendorSalesReturnsModel extends VendorSalesReturnsEntity {
  const VendorSalesReturnsModel({
    super.id,
    super.code,
    super.date,
    super.time,
    super.items,
  });
  factory VendorSalesReturnsModel.fromJson(Map<String, dynamic> json) {
    return VendorSalesReturnsModel(
      id: json['id'],
      code: json['code'],
      date: json['date'],
      time: json['time'],
      items: json["items"] != null
          ? List<VendorSalesReturnsItemModel>.from(
              json["items"].map((x) => VendorSalesReturnsItemModel.fromJson(x)),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'date': date,
      'time': time,
      "items": List<dynamic>.from(
        (items?.map((x) => (x as VendorSalesReturnsItemModel?)?.toJson())) ??
            [],
      ),
    };
  }
}

class VendorSalesReturnsItemModel extends VendorSalesReturnsItem {
  const VendorSalesReturnsItemModel({
    super.itemId,
    super.itemName,
    super.photo,
    super.quantity,
  });

  factory VendorSalesReturnsItemModel.fromJson(Map<String, dynamic> json) =>
      VendorSalesReturnsItemModel(
        itemId: json["item_id"],
        itemName: json["item_name"],
        photo: json["photo"],
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
    "item_id": itemId,
    "item_name": itemName,
    "photo": photo,
    "quantity": quantity,
  };
}
