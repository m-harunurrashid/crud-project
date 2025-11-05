import 'package:crud_project/Screen/ProductCreateScreen.dart';
import 'package:crud_project/Screen/ProductUpdateScreen.dart';
import 'package:crud_project/styl/style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../RestAPI/RestClient.dart';

class ProductgridViewscreen extends StatefulWidget {
  const ProductgridViewscreen({super.key});

  @override
  State<ProductgridViewscreen> createState() => _ProductgridViewscreenState();
}

class _ProductgridViewscreenState extends State<ProductgridViewscreen> {
  List ProductList = [];
  bool Loading = true;

  @override
  void initState() {
    CallData();
    super.initState();
  }

  CallData() async {
    Loading = true;
    var data = await ProductGridViewListRequest();
    setState(() {
      ProductList = data;
      Loading = false;
    });
  }

  DeleteItem(id) async {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Delete !"),
            content: Text("Onece delete, you can't get it back"),
            actions: [
              OutlinedButton(onPressed: () async {
                Navigator.pop(context);
                setState(() {Loading=true;});
                await ProductDeleteRequest(id);
               await CallData();
              }, child: Text('Yes')),
              OutlinedButton(onPressed: () {
                Navigator.pop(context);
              }, child: Text('No'))
            ],
          );
        }
    );
  }

  GotoUpdate(context,productItem){
    Navigator.push(context,
        MaterialPageRoute(
            builder: (builder)=>
                Productupdatescreen(productItem)
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'List Product',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Stack(
        children: [
          ScreenBackground(context),
          Container(
            child: Loading
                ? (Center(child: CircularProgressIndicator()))
                : RefreshIndicator(
                    onRefresh: () async {
                      await CallData();
                    },
                    child: (GridView.builder(
                      gridDelegate: ProductgridViewStyle(),
                      itemCount: ProductList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Image.network(
                                  ProductList[index]['Img'],
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.fromLTRB(5, 5, 5, 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(ProductList[index]["ProductName"]),
                                    SizedBox(height: 7),
                                    Text(
                                      "Price" +
                                          ProductList[index]["UnitPrice"] +
                                          "BDT",
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        OutlinedButton(
                                          onPressed: () {

                                            GotoUpdate(context,ProductList[index]);

                                            },
                                          child: Icon(
                                            CupertinoIcons.ellipsis_circle,
                                            size: 18,
                                            color: colorGreen,
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        OutlinedButton(
                                          onPressed: () {
                                            DeleteItem(ProductList[index]['_id']);
                                          },
                                          child: Icon(
                                            CupertinoIcons.delete,
                                            size: 18,
                                            color: colorRed,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(context,
                MaterialPageRoute(
                    builder: (builder)=>
                        Productcreatescreen()
                )
            );
          },
        child: Icon(Icons.add),),
    );
  }
}
