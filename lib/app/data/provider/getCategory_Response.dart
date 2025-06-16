import 'package:json_annotation/json_annotation.dart';

part 'getCategory_Response.g.dart';

@JsonSerializable()
class GetCategories {
  bool? status;
  List<CategoryData>? data;
  String? message;

  GetCategories({this.status, this.data, this.message});

  factory GetCategories.fromJson(Map<String, dynamic> json) => _$GetCategoriesFromJson(json);

  Map<String, dynamic> toJson() => _$GetCategoriesToJson(this);
}

@JsonSerializable()
class CategoryData {
  String? id;
  String? code;
  String? name;
  String? image;
  String? status;
  List<Subcategory>? subcategory;

  CategoryData({this.id, this.code, this.name, this.image, this.status, this.subcategory});

  factory CategoryData.fromJson(Map<String, dynamic> json) => _$CategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDataToJson(this);
}

@JsonSerializable()
class Subcategory {
  String? id;
  @JsonKey(name: "category_id")
  String? categoryId;
  String? code;
  String? name;
  String? image;

  Subcategory({this.id, this.categoryId, this.code, this.name, this.image});

  factory Subcategory.fromJson(Map<String, dynamic> json) => _$SubcategoryFromJson(json);

  Map<String, dynamic> toJson() => _$SubcategoryToJson(this);
}
