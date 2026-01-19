import 'package:crud_project/RestAPI/rest_client.dart';
import 'package:flutter/material.dart';

import '../style/style.dart';

class ProductCreateScreen extends StatefulWidget {
  const ProductCreateScreen({super.key});

  @override
  State<ProductCreateScreen> createState() => _ProductCreateScreenState();
}

class _ProductCreateScreenState extends State<ProductCreateScreen> {
  Map<String, String> formValues = {
    "Img": "",
    "ProductCode": "",
    "ProductName": "",
    "Qty": "",
    "TotalPrice": "",
    "UnitPrice": "",
  };
  bool loading = false;

  inputOnChange(mapKey, textValue) {
    setState(() {
      formValues.update(mapKey, (value) => textValue);
    });
  }

  formOnSubmit() async {
    if (formValues['Img']!.length == 0) {
      ErroToast('Image Link Required !');
    } else if (formValues['ProductCode']!.length == 0) {
      ErroToast('Product Code Required !');
    } else if (formValues['ProductName']!.length == 0) {
      ErroToast('Product Name Required !');
    } else if (formValues['Qty']!.length == 0) {
      ErroToast('Product Qty Required !');
    } else if (formValues['TotalPrice']!.length == 0) {
      ErroToast('Total Price Required !');
    } else if (formValues['UnitPrice']!.length == 0) {
      ErroToast('Unit Price Required !');
    } else {
      setState(() {
        loading = true;
      });
      await productCreateRequest(formValues);
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Flutter CRUD App',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.teal.shade800,
      ),
      body: Stack(
        children: [
          ScreenBackground(context),
          Container(
            child: loading ? (Center(child: CircularProgressIndicator()))
                : ((SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        TextFormField(
                          onChanged: (textValue) {
                            inputOnChange("ProductName", textValue);
                          },
                          decoration: AppInputDecoration('Product Name'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          onChanged: (textValue) {
                            inputOnChange("ProductCode", textValue);
                          },
                          decoration: AppInputDecoration('Product Code'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          onChanged: (textValue) {
                            inputOnChange("Img", textValue);
                          },
                          decoration: AppInputDecoration('Product Image'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          onChanged: (textValue) {
                            inputOnChange("UnitPrice", textValue);
                          },
                          decoration: AppInputDecoration('Product Unit Price'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          onChanged: (textValue) {
                            inputOnChange("TotalPrice", textValue);
                          },
                          decoration: AppInputDecoration('Total Price'),
                        ),
                        SizedBox(height: 20),
                        AppDropDownStyle(
                          DropdownButton(
                            value: formValues['Qty'],
                            items: [
                              DropdownMenuItem(
                                value: '',
                                child: Text('Select Qt'),
                              ),
                              DropdownMenuItem(
                                value: '1 pcs',
                                child: Text('1 pcs'),
                              ),
                              DropdownMenuItem(
                                value: '2 pcs',
                                child: Text('2 pcs'),
                              ),
                              DropdownMenuItem(
                                value: '3 pcs',
                                child: Text('3 pcs'),
                              ),
                              DropdownMenuItem(
                                value: '4 pcs',
                                child: Text('4 pcs'),
                              ),
                            ],
                            onChanged: (textValue) {
                              inputOnChange('Qty', textValue);
                            },
                            underline: Container(),
                            isExpanded: true,
                          ),
                        ),
                        SizedBox(height: 20),
                        ElevatedButton(
                          style: AppButtonStyle(),
                          onPressed: () {
                            formOnSubmit();
                          },
                          child: SuccessButtonChild('Submit'),
                        ),
                      ],
                    ),
                  ))),
          ),
        ],
      ),
    );
  }
}
