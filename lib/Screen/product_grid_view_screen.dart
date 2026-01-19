import 'package:crud_project/Screen/product_create_screen.dart';
import 'package:crud_project/Screen/product_update_creen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../RestAPI/rest_client.dart';
import '../style/style.dart';

class ProductGridViewScreen extends StatefulWidget {
  const ProductGridViewScreen({super.key});

  @override
  State<ProductGridViewScreen> createState() => _ProductGridViewScreenState();
}

class _ProductGridViewScreenState extends State<ProductGridViewScreen> {
  List productList = [];
  bool loading = true;

  @override
  void initState() {
    callData();
    super.initState();
  }

  callData() async {
    loading = true;
    var data = await productGridViewListRequest();
    setState(() {
      productList = data;
      loading = false;
    });
  }

  deleteItem(id) async {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Delete !"),
            content: Text("Onece delete, you can't get it back"),
            actions: [
              OutlinedButton(onPressed: () async {
                Navigator.pop(context);
                setState(() {loading=true;});
                await productDeleteRequest(id);
               await callData();
              }, child: Text('Yes')),
              OutlinedButton(onPressed: () {
                Navigator.pop(context);
              }, child: Text('No'))
            ],
          );
        }
    );
  }

  gotoUpdate(context,productItem){
    Navigator.push(context,
        MaterialPageRoute(
            builder: (builder)=>
                ProductUpdateScreen(productItem)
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
            child: loading
                ? (Center(child: CircularProgressIndicator()))
                : RefreshIndicator(
                    onRefresh: () async {
                      await callData();
                    },
                    child: (GridView.builder(
                      gridDelegate: ProductgridViewStyle(),
                      itemCount: productList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Image.network(
                                  productList[index]['Img'],
                                  fit: BoxFit.fill,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.fromLTRB(5, 5, 5, 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(productList[index]["ProductName"]),
                                    SizedBox(height: 7),
                                    Text(
                                      'Price' +
                                          productList[index]['UnitPrice'] +
                                          'BDT',
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        OutlinedButton(
                                          onPressed: () {

                                            gotoUpdate(context,productList[index]);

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
                                            deleteItem(productList[index]['_id']);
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
                        ProductCreateScreen()
                )
            );
          },
        child: Icon(Icons.add),),
    );
  }
}
