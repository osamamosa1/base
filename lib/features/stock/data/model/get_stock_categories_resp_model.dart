import '/core/base_classes/base_list_response.dart';
import '/features/stock/domain/entity/category_item_entity.dart';

class CategoriesRespModel extends BaseListResponse {
  const CategoriesRespModel({super.data});
  factory CategoriesRespModel.fromJson(Map<String, dynamic> json) {
    return CategoriesRespModel(
      data: json["categories"] == null
          ? []
          : List<CategoryModel>.from(
              json["categories"]!.map((x) => CategoryModel.fromJson(x)),
            ),
    );
  }
  Map<String, dynamic> toJson() => {
    "categories": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class CategoryModel extends CategoryEntity {
  const CategoryModel({super.id, super.name, super.createdAt, super.updatedAt});

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json["id"],
    name: json["name"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}
