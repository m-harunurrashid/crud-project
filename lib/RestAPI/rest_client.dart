import 'dart:convert';
import 'package:http/http.dart' as http;
import '../style/style.dart';

// Read Product List
Future<List> productGridViewListRequest() async {
  var url = Uri.parse("https://crud.teamrabbil.com/api/v1/ReadProduct");
  var postHeader = {"Content-Type": "application/json"};
  var response = await http.get(url, headers: postHeader);
  var resultCode = response.statusCode;
  var resultBody = json.decode(response.body);
  var status = resultBody['status']?.toString();
  var data = resultBody['data'];

  if (resultCode == 200 && status == "success" && data is List) {
    SuccessToast("Request Success");
    return data;
  } else {
    ErroToast("Request fail ! try again");
    return [];
  }
}

// Create Product
Future<bool> productCreateRequest(Map<String, dynamic> formValues) async {
  var url = Uri.parse("https://crud.teamrabbil.com/api/v1/CreateProduct");
  var postBody = json.encode(formValues);
  var postHeader = {"Content-Type": "application/json"};
  var response = await http.post(url, headers: postHeader, body: postBody);
  var resultCode = response.statusCode;
  var resultBody = json.decode(response.body);

  var status = resultBody['status']?.toString();

  if (resultCode == 200 && status == "success") {
    SuccessToast("Request Success");
    return true;
  } else {
    ErroToast("Request fail ! try again");
    return false;
  }
}

// Delete Product
Future<bool> productDeleteRequest(id) async {
  var url = Uri.parse("https://crud.teamrabbil.com/api/v1/DeleteProduct/${id.toString()}");
  var postHeader = {"Content-Type": "application/json"};
  var response = await http.get(url, headers: postHeader);
  var resultCode = response.statusCode;
  var resultBody = json.decode(response.body);

  var status = resultBody['status']?.toString();

  if (resultCode == 200 && status == "success") {
    SuccessToast("Request Success");
    return true;
  } else {
    ErroToast("Request fail ! try again");
    return false;
  }
}

// Update Product
Future<bool> productUpdateRequest(Map<String, dynamic> formValues, id) async {
  var url = Uri.parse("https://crud.teamrabbil.com/api/v1/UpdateProduct/${id.toString()}");
  var postBody = json.encode(formValues);
  var postHeader = {"Content-Type": "application/json"};
  var response = await http.post(url, headers: postHeader, body: postBody);
  var resultCode = response.statusCode;
  var resultBody = json.decode(response.body);

  var status = resultBody['status']?.toString();

  if (resultCode == 200 && status == "success") {
    SuccessToast("Request Success");
    return true;
  } else {
    ErroToast("Request fail ! try again");
    return false;
  }
}
