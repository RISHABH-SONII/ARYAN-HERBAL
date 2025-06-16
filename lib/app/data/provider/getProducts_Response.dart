import 'package:json_annotation/json_annotation.dart';

part 'getProducts_Response.g.dart';

@JsonSerializable()
class GetProductsResponse {
  String? message;
  @JsonKey(name: 'total_items')
  int? totalItems;
  @JsonKey(name: 'in_cart')
  int? itemsInCart;
  bool? status;
  List<ProductsData>? data;

  GetProductsResponse({this.message, this.totalItems, this.itemsInCart, this.status, this.data});

  factory GetProductsResponse.fromJson(Map<String, dynamic> json) => _$GetProductsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetProductsResponseToJson(this);
}

@JsonSerializable()
class ProductsData {
  String? productid;
  String? image;
  String? code;
  String? name;
  String? cname;
  String? price;
  String? availability;
  String? status;
  int? quantity;

  ProductsData({this.productid, this.image, this.code, this.name, this.cname, this.price, this.availability, this.status, this.quantity});

  factory ProductsData.fromJson(Map<String, dynamic> json) => _$ProductsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsDataToJson(this);
}
