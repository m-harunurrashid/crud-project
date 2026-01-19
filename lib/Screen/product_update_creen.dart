import 'package:crud_project/RestAPI/rest_client.dart';
import 'package:crud_project/Screen/product_grid_view_screen.dart';
import 'package:flutter/material.dart';
import '../style/style.dart';

class ProductUpdateScreen extends StatefulWidget {
  final Map productItem;

  const ProductUpdateScreen(this.productItem, {super.key});

  @override
  State<ProductUpdateScreen> createState() => _ProductUpdateScreenState();
}

class _ProductUpdateScreenState extends State<ProductUpdateScreen> {
  Map<String, String> formValues = {"Img": "", "ProductCode": "", "ProductName": "", "Qty": "", "TotalPrice": "", "UnitPrice": ""};
  bool loading = false;

  @override
  void initState() {
    super.initState();
    setState(() {
    formValues.update("Img", (value)=> widget.productItem["Img"]);
    formValues.update("ProductCode", (value)=>widget.productItem["ProductCode"]);
    formValues.update("ProductName", (value)=>widget.productItem["ProductName"]);
    formValues.update("Qty", (value)=>widget.productItem["Qty"]);
    formValues.update("TotalPrice", (value)=>widget.productItem["TotalPrice"]);
    formValues.update("UnitPrice", (value)=>widget.productItem["UnitPrice"]);
    });
  }

  inputOnChange(mapKey, textValue) {
    setState(() {
      formValues.update(mapKey, (value) => textValue);
    });
  }

  formOnSubmit() async {
    if (formValues['Img']!.isEmpty) {
      ErroToast('Image Link Required !');
    } else if (formValues['ProductCode']!.isEmpty) {
      ErroToast('Product Code Required !');
    } else if (formValues['ProductName']!.isEmpty) {
      ErroToast('Product Name Required !');
    } else if (formValues['Qty']!.isEmpty) {
      ErroToast('Product Qty Required !');
    } else if (formValues['TotalPrice']!.isEmpty) {
      ErroToast('Total Price Required !');
    } else if (formValues['UnitPrice']!.isEmpty) {
      ErroToast('Unit Price Required !');
    } else {
      setState(() {
        loading = true;
      });
      await productUpdateRequest(formValues, widget.productItem['_id']);

      if (mounted) {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => ProductGridViewScreen()),
                (Route route) => false
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Update Product',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.teal.shade800,
      ),
      body: Stack(
        children: [
          ScreenBackground(context),
          Container(
            child: loading
                ? (Center(child: CircularProgressIndicator()))
                : ((SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        TextFormField(
                          initialValue:formValues ["ProductName"],
                          onChanged: (textValue) {
                            inputOnChange("ProductName", textValue);
                          },
                          decoration: AppInputDecoration('Product Name'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:formValues ["ProductCode"],
                          onChanged: (textValue) {
                            inputOnChange("ProductCode", textValue);
                          },
                          decoration: AppInputDecoration('Product Code'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:formValues ["Img"],
                          onChanged: (textValue) {
                            inputOnChange("Img", textValue);
                          },
                          decoration: AppInputDecoration('Product Image'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:formValues ["UnitPrice"],
                          onChanged: (textValue) {
                            inputOnChange("UnitPrice", textValue);
                          },
                          decoration: AppInputDecoration('Product Unit Price'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:formValues ["TotalPrice"],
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
