import 'package:json_annotation/json_annotation.dart';

part 'getOrderHistory_Response.g.dart';

@JsonSerializable()
class GetOrderHistory {
  bool? status;
  String? message;
  List<OrderHistoryData>? data;

  GetOrderHistory({this.status, this.message, this.data});

  factory GetOrderHistory.fromJson(Map<String, dynamic> json) => _$GetOrderHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$GetOrderHistoryToJson(this);
}

@JsonSerializable()
class OrderHistoryData {
  String? id;
  String? date;
  @JsonKey(name: 'reference_no')
  String? referenceNo;
  String? biller;
  String? customer;
  String? supplier;
  @JsonKey(name: 'grand_total')
  String? grandTotal;
  String? status;
  @JsonKey(name: 'total_items')
  String? totalItems;
  String? invoice;

  OrderHistoryData(
      {this.id, this.date, this.referenceNo, this.biller, this.customer, this.supplier, this.grandTotal, this.status, this.totalItems, this.invoice});

  factory OrderHistoryData.fromJson(Map<String, dynamic> json) => _$OrderHistoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$OrderHistoryDataToJson(this);
}
