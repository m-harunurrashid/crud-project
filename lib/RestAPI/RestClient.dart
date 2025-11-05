import 'dart:convert';
import 'package:http/http.dart' as http;
import '../styl/style.dart';

// Read Product List
Future<List> ProductGridViewListRequest() async {
  var URL = Uri.parse("https://crud.teamrabbil.com/api/v1/ReadProduct");
  var PostHeader = {"Content-Type": "application/json"};
  var response = await http.get(URL, headers: PostHeader);
  var ResultCode = response.statusCode;
  var ResultBody = json.decode(response.body);

  var status = ResultBody['status']?.toString();
  var data = ResultBody['data'];

  if (ResultCode == 200 && status == "success" && data is List) {
    SuccessToast("Request Success");
    return data;
  } else {
    ErroToast("Request fail ! try again");
    return [];
  }
}

// Create Product
Future<bool> ProductCreatRequest(Map<String, dynamic> FormValues) async {
  var URL = Uri.parse("https://crud.teamrabbil.com/api/v1/CreateProduct");
  var PostBody = json.encode(FormValues);
  var PostHeader = {"Content-Type": "application/json"};
  var response = await http.post(URL, headers: PostHeader, body: PostBody);
  var ResultCode = response.statusCode;
  var ResultBody = json.decode(response.body);

  var status = ResultBody['status']?.toString();

  if (ResultCode == 200 && status == "success") {
    SuccessToast("Request Success");
    return true;
  } else {
    ErroToast("Request fail ! try again");
    return false;
  }
}

// Delete Product
Future<bool> ProductDeleteRequest(id) async {
  var URL = Uri.parse("https://crud.teamrabbil.com/api/v1/DeleteProduct/${id.toString()}");
  var PostHeader = {"Content-Type": "application/json"};
  var response = await http.get(URL, headers: PostHeader);
  var ResultCode = response.statusCode;
  var ResultBody = json.decode(response.body);

  var status = ResultBody['status']?.toString();

  if (ResultCode == 200 && status == "success") {
    SuccessToast("Request Success");
    return true;
  } else {
    ErroToast("Request fail ! try again");
    return false;
  }
}

// Update Product
Future<bool> ProductUpdateRequest(Map<String, dynamic> FormValues, id) async {
  var URL = Uri.parse("https://crud.teamrabbil.com/api/v1/UpdateProduct/${id.toString()}");
  var PostBody = json.encode(FormValues);
  var PostHeader = {"Content-Type": "application/json"};
  var response = await http.post(URL, headers: PostHeader, body: PostBody);
  var ResultCode = response.statusCode;
  var ResultBody = json.decode(response.body);

  var status = ResultBody['status']?.toString();

  if (ResultCode == 200 && status == "success") {
    SuccessToast("Request Success");
    return true;
  } else {
    ErroToast("Request fail ! try again");
    return false;
  }
}
