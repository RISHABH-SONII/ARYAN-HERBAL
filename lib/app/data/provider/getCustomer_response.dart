import 'package:json_annotation/json_annotation.dart';

part 'getCustomer_response.g.dart';

@JsonSerializable()
class GetCustomersResponse {
  String? message;
  bool? status;
  List<GetCustomersData>? data;

  GetCustomersResponse({this.message, this.status, this.data});

  factory GetCustomersResponse.fromJson(Map<String, dynamic> json) => _$GetCustomersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetCustomersResponseToJson(this);
}

@JsonSerializable()
class GetCustomersData {
  String? id;
  String? company;
  String? name;
  String? email;
  String? phone;
  String? city;
  @JsonKey(name: 'customer_group_name')
  String? customerGroupName;
  @JsonKey(name: 'vat_no')
  String? vatNo;
  String? commission;

  GetCustomersData({this.id, this.company, this.name, this.email, this.phone, this.city, this.customerGroupName, this.vatNo, this.commission});

  factory GetCustomersData.fromJson(Map<String, dynamic> json) => _$GetCustomersDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetCustomersDataToJson(this);
}
