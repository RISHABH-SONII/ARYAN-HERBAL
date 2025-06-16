import 'package:json_annotation/json_annotation.dart';

part 'normal_Response.g.dart';

@JsonSerializable()
class NormalResponse {
  bool? status;
  @JsonKey(name: 'total_products')
  int? totalProducts;
  String? message;

  NormalResponse({this.status, this.totalProducts, this.message});

  factory NormalResponse.fromJson(Map<String, dynamic> json) => _$NormalResponseFromJson(json);

  Map<String, dynamic> toJson() => _$NormalResponseToJson(this);
}
