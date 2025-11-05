import 'package:crud_project/RestAPI/RestClient.dart';
import 'package:crud_project/Screen/ProductGridViewScreen.dart';
import 'package:crud_project/styl/style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Productupdatescreen extends StatefulWidget {
  final Map productItem;

  const Productupdatescreen(this.productItem);

  @override
  State<Productupdatescreen> createState() => _ProductupdatescreenState();
}

class _ProductupdatescreenState extends State<Productupdatescreen> {
  Map<String, String> FormValues = {"Img": "", "ProductCode": "", "ProductName": "", "Qty": "", "TotalPrice": "", "UnitPrice": ""};
  bool Loading = false;

  @override
  void initState() {
    setState(() {
    FormValues.update("Img", (value)=> widget.productItem["Img"]);
    FormValues.update("ProductCode", (value)=>widget.productItem["ProductCode"]);
    FormValues.update("ProductName", (value)=>widget.productItem["ProductName"]);
    FormValues.update("Qty", (value)=>widget.productItem["Qty"]);
    FormValues.update("TotalPrice", (value)=>widget.productItem["TotalPrice"]);
    FormValues.update("UnitPrice", (value)=>widget.productItem["UnitPrice"]);
    });
  }

  InputOnChange(Mapkey, Textvalue) {
    setState(() {
      FormValues.update(Mapkey, (value) => Textvalue);
    });
  }

  FormOnSubmit() async {
    if (FormValues['Img']!.length == 0) {
      ErroToast('Image Link Required !');
    } else if (FormValues['ProductCode']!.length == 0) {
      ErroToast('Product Code Required !');
    } else if (FormValues['ProductName']!.length == 0) {
      ErroToast('Product Name Required !');
    } else if (FormValues['Qty']!.length == 0) {
      ErroToast('Product Qty Required !');
    } else if (FormValues['TotalPrice']!.length == 0) {
      ErroToast('Total Price Required !');
    } else if (FormValues['UnitPrice']!.length == 0) {
      ErroToast('Unit Price Required !');
    } else {
      setState(() {
        Loading = true;
      });
      await ProductUpdateRequest(FormValues, widget.productItem['_id']);

      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context)=>ProductgridViewscreen()),
          (Route route)=>false
      );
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
            child: Loading
                ? (Center(child: CircularProgressIndicator()))
                : ((SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        TextFormField(
                          initialValue:FormValues ["ProductName"],
                          onChanged: (Textvalue) {
                            InputOnChange("ProductName", Textvalue);
                          },
                          decoration: AppInputDecoration('Product Name'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:FormValues ["ProductCode"],
                          onChanged: (Textvalue) {
                            InputOnChange("ProductCode", Textvalue);
                          },
                          decoration: AppInputDecoration('Product Code'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:FormValues ["Img"],
                          onChanged: (Textvalue) {
                            InputOnChange("Img", Textvalue);
                          },
                          decoration: AppInputDecoration('Product Image'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:FormValues ["UnitPrice"],
                          onChanged: (Textvalue) {
                            InputOnChange("UnitPrice", Textvalue);
                          },
                          decoration: AppInputDecoration('Product Unit Price'),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          initialValue:FormValues ["TotalPrice"],
                          onChanged: (Textvalue) {
                            InputOnChange("TotalPrice", Textvalue);
                          },
                          decoration: AppInputDecoration('Total Price'),
                        ),
                        SizedBox(height: 20),
                        AppDropDownStyle(
                          DropdownButton(
                            value: FormValues['Qty'],
                            items: [
                              DropdownMenuItem(
                                child: Text('Select Qt'),
                                value: '',
                              ),
                              DropdownMenuItem(
                                child: Text('1 pcs'),
                                value: '1 pcs',
                              ),
                              DropdownMenuItem(
                                child: Text('2 pcs'),
                                value: '2 pcs',
                              ),
                              DropdownMenuItem(
                                child: Text('3 pcs'),
                                value: '3 pcs',
                              ),
                              DropdownMenuItem(
                                child: Text('4 pcs'),
                                value: '4 pcs',
                              ),
                            ],
                            onChanged: (Textvalue) {
                              InputOnChange('Qty', Textvalue);
                            },
                            underline: Container(),
                            isExpanded: true,
                          ),
                        ),
                        SizedBox(height: 20),

                        Container(
                          child: ElevatedButton(
                            style: AppButtonStyle(),
                            onPressed: () {
                              FormOnSubmit();
                            },
                            child: SuccessButtonChild('Submit'),
                          ),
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
