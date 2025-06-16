import 'package:json_annotation/json_annotation.dart';

part 'getProductDetails_response.g.dart';

@JsonSerializable()
class GetProductsDetailsResponse {
  String? message;
  bool? status;
  ProductsDetailsData? data;

  GetProductsDetailsResponse({this.message, this.status, this.data});

  factory GetProductsDetailsResponse.fromJson(Map<String, dynamic> json) => _$GetProductsDetailsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetProductsDetailsResponseToJson(this);
}

@JsonSerializable()
class ProductsDetailsData {
  Product? product;
  List<ProductImages>? images;

  ProductsDetailsData({this.product, this.images});

  factory ProductsDetailsData.fromJson(Map<String, dynamic> json) => _$ProductsDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsDetailsDataToJson(this);
}

@JsonSerializable()
class Product {
  String? id;
  String? name;
  String? price;
  String? availability;
  String? details;
  int? quantity;

  Product({this.id, this.name, this.price, this.availability, this.details, this.quantity});

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}

@JsonSerializable()
class ProductImages {
  String? id;
  @JsonKey(name: 'product_id')
  String? productId;
  String? photo;

  ProductImages({this.id, this.productId, this.photo});

  factory ProductImages.fromJson(Map<String, dynamic> json) => _$ProductImagesFromJson(json);

  Map<String, dynamic> toJson() => _$ProductImagesToJson(this);
}
