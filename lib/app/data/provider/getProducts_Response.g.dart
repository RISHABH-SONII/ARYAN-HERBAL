// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getProducts_Response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProductsResponse _$GetProductsResponseFromJson(Map<String, dynamic> json) =>
    GetProductsResponse(
      message: json['message'] as String?,
      totalItems: (json['total_items'] as num?)?.toInt(),
      itemsInCart: (json['in_cart'] as num?)?.toInt(),
      status: json['status'] as bool?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ProductsData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetProductsResponseToJson(
        GetProductsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'total_items': instance.totalItems,
      'in_cart': instance.itemsInCart,
      'status': instance.status,
      'data': instance.data,
    };

ProductsData _$ProductsDataFromJson(Map<String, dynamic> json) => ProductsData(
      productid: json['productid'] as String?,
      image: json['image'] as String?,
      code: json['code'] as String?,
      name: json['name'] as String?,
      cname: json['cname'] as String?,
      price: json['price'] as String?,
      availability: json['availability'] as String?,
      status: json['status'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProductsDataToJson(ProductsData instance) =>
    <String, dynamic>{
      'productid': instance.productid,
      'image': instance.image,
      'code': instance.code,
      'name': instance.name,
      'cname': instance.cname,
      'price': instance.price,
      'availability': instance.availability,
      'status': instance.status,
      'quantity': instance.quantity,
    };
