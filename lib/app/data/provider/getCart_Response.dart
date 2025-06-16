import 'package:json_annotation/json_annotation.dart';

part 'getCart_Response.g.dart';

@JsonSerializable()
class GetCartResponse {
  String? message;
  List<CartData>? data;
  @JsonKey(name: 'total_items')
  int? totalItems;
  @JsonKey(name: 'net_unit_total_price')
  double? netUnitTotalPrice;

  @JsonKey(name: 'sub_total_price')
  double? subTotalPrice;
  @JsonKey(name: 'total_vat_price')
  double? totalVatPrice;
  @JsonKey(name: 'gross_total_price')
  int? grossTotalPrice;
  bool? status;

  GetCartResponse({
    this.message,
    this.data,
    this.subTotalPrice,
    this.totalItems,
    this.netUnitTotalPrice,
    this.totalVatPrice,
    this.grossTotalPrice,
    this.status,
  });

  factory GetCartResponse.fromJson(Map<String, dynamic> json) => _$GetCartResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetCartResponseToJson(this);
}

@JsonSerializable()
class CartData {
  String? id;
  String? image;
  String? name;
  dynamic price;
  int? quantity;
  String? vat;
  String? discount;
  @JsonKey(name: 'unit_price')
  String? unitPrice;
  @JsonKey(name: 'category_id')
  String? categoryId;
  @JsonKey(name: 'tax_rate')
  TaxRate? taxRate;
  @JsonKey(name: 'tax_method')
  String? taxMethod;
  String? tax;
  @JsonKey(name: 'pr_tax_val')
  double? prTaxVal;
  @JsonKey(name: 'pr_tax_rate')
  int? prTaxRate;
  @JsonKey(name: 'net_unit_price')
  double? netUnitPrice;
  @JsonKey(name: 'gross_total')
  int? grossTotal;
  @JsonKey(name: 'price_per_product')
  int? pricePerProduct;
  @JsonKey(name: 'total_vat')
  int? totalVat;
  @JsonKey(name: 'no_quanity_tax_val')
  dynamic? noQuantityTaxVal;
  @JsonKey(name: 'original_price')
  String? originalPrice;

  CartData({
    this.id,
    this.image,
    this.name,
    this.price,
    this.quantity,
    this.vat,
    this.discount,
    this.unitPrice,
    this.categoryId,
    this.taxRate,
    this.taxMethod,
    this.tax,
    this.prTaxVal,
    this.prTaxRate,
    this.netUnitPrice,
    this.grossTotal,
    this.pricePerProduct,
    this.totalVat,
    this.noQuantityTaxVal,
    this.originalPrice,
  });

  factory CartData.fromJson(Map<String, dynamic> json) => _$CartDataFromJson(json);

  Map<String, dynamic> toJson() => _$CartDataToJson(this);
}

@JsonSerializable()
class TaxRate {
  String? id;
  String? name;
  String? code;
  String? rate;
  String? type;

  TaxRate({this.id, this.name, this.code, this.rate, this.type});

  factory TaxRate.fromJson(Map<String, dynamic> json) => _$TaxRateFromJson(json);

  Map<String, dynamic> toJson() => _$TaxRateToJson(this);
}
