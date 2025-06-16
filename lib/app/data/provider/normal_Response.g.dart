// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'normal_Response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NormalResponse _$NormalResponseFromJson(Map<String, dynamic> json) =>
    NormalResponse(
      status: json['status'] as bool?,
      totalProducts: (json['total_products'] as num?)?.toInt(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$NormalResponseToJson(NormalResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'total_products': instance.totalProducts,
      'message': instance.message,
    };
