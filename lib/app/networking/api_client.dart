import 'package:aryanherbals/app/data/provider/getCustomer_response.dart';
import 'package:aryanherbals/app/data/provider/getProductDetails_response.dart';
import 'package:aryanherbals/app/data/provider/getProducts_Response.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart';

import '../data/provider/getCart_Response.dart';
import '../data/provider/getCategory_Response.dart';
import '../data/provider/getNotification_Response.dart';
import '../data/provider/getOrderHistory_Response.dart';
import '../data/provider/login_response.dart';
import '../data/provider/normal_Response.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: 'https://aryanuk.com/sma/api/')
abstract class ApiClient {
  factory ApiClient() {
    Dio dio = Dio(BaseOptions(
      contentType: "application/json",
      receiveTimeout: const Duration(milliseconds: 30000),
      connectTimeout: const Duration(milliseconds: 30000),
    ));

    dio.interceptors.add(PrettyDioLogger(requestBody: true, requestHeader: true, responseBody: true, responseHeader: true));
    return _ApiClient(dio);
  }

  @MultiPart()
  @POST("login")
  Future<LoginResponse> userLogin(@Part(name: 'identity') String identity,
      @Part(name: 'password') String password,
      @Part(name: 'remember') bool remember,);

  @GET("get-customers")
  Future<GetCustomersResponse> getCustomers(@Header("Authorization") String authorization,);

  @POST("get-products")
  Future<GetProductsResponse> getProducts(@Header("Authorization") String authorization,
      @Part(name: 'customer_id') String id,
      @Part(name: 'category_id') String cid,
      @Part(name: 'subcategory_id') String sid,);

  @POST("get-product/{pID}")
  Future<GetProductsDetailsResponse> getProductDetails(@Path('pID') String pid,
      @Part(name: 'customer_id') int customerId,
      @Header("Authorization") String authorization,);

  @POST("logout")
  Future<NormalResponse> logoutUser(@Header("Authorization") String authorization,);

  @POST("send-quotation")
  Future<dynamic> submitOrder(@Header("Authorization") String authorization, @Body() @Field() Map<String, dynamic> orderDetails);

  @POST("add-to-cart")
  Future<NormalResponse> addToCart(@Header("Authorization") String authorization,
      @Part(name: 'customer_id') int customerId,
      @Part(name: 'product_id') int productId,
      @Part(name: 'quantity') int quantity,
      @Part(name: 'vat') String vat,
      @Part(name: 'unit_price') String unitPrice,
      @Part(name: 'discount') var discount,);

  @POST("add-to-cart")
  Future<NormalResponse> editPrice(@Header("Authorization") String authorization,
      @Part(name: 'customer_id') int customerId,
      @Part(name: 'product_id') int productId,
      @Part(name: 'quantity') int quantity,
      @Part(name: 'vat') String vat,
      @Part(name: 'unit_price') String unitPrice,
      @Part(name: 'discount') var discount,);

  @POST("remove-cart-item")
  Future<NormalResponse> removeFromCart(@Header("Authorization") String authorization,
      @Part(name: 'customer_id') String customerId,
      @Part(name: 'product_id') int productId,
      @Part(name: 'quantity') int quantity,);

  @POST("remove-cart-product")
  Future<NormalResponse> deleteProductFromCart(@Header("Authorization") String authorization,
      @Part(name: 'product_id') int productId,);

  @POST("get-cart")
  Future<GetCartResponse> getCart(@Header("Authorization") String authorization,
      @Part(name: 'customer_id') String customerId,);

  @GET("order-history")
  Future<GetOrderHistory> getOrderHistory(@Header("Authorization") String authorization,);

  @POST("single-order-history")
  Future<GetOrderHistory> getSingleOrderHistory(@Header("Authorization") String authorization,
      @Part(name: 'customer_id') int customerId,);

  @GET("get-categories")
  Future<GetCategories> getCategories(@Header("Authorization") String authorization,);



  @GET("get-notifications")
  Future<GetNotifications> getNotifications(@Header("Authorization") String authorization,);

  @POST("search-customer")
  Future<GetCustomersResponse> searchCustomer(@Header("Authorization") String authorization,
      @Part(name: 'search') String search,);

  @POST("create-customer")
  Future<NormalResponse> createCustomer(@Header("Authorization") String authorization,
      @Part(name: "name") String name,
      @Part(name: "mobile_number") String mobileNumber,
      @Part(name: "email_address") String emailAddress,
      @Part(name: "gstin_number") String gstinNumber,
      // @Part(name: "pan_card") File panCard,
      // @Part(name: "adhar_card") File adharCard,
      @Part(name: "address") String address,);

}
