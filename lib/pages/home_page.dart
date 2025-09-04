// ignore_for_file: public_member_api_docs, sort_constructors_first

import "dart:convert";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_catalog/core/store.dart";
import "package:flutter_catalog/models/cart.dart";
import "package:flutter_catalog/utils/routes.dart";
import "package:flutter_catalog/widgets/home_widgets/catalog_header.dart";
import "package:flutter_catalog/widgets/home_widgets/catalog_list.dart";
import "package:velocity_x/velocity_x.dart";
import "../models/catalog.dart";
// import "package:http/http.dart" as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final url = "";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    await Future.delayed(Duration(seconds: 3));

  // CODE TO GET DATA FROM URL : - REPLACE IT WITH THE BELOW TWO LINES -
    // final response = await http.get(Uri.parse(url));
    // final catalogJson = response.body;


    final catalogJson = await rootBundle.loadString(
      "assets/files/catalog.json");

    final decodedData = jsonDecode(catalogJson);
    var productsData = decodedData["Products"];
    CatalogModel.items = List.from(
      productsData,
    ).map<Item>((item) => Item.fromMap(item)).toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final CartModel cart = (VxState.store as MyStore).cart;
    return Scaffold(
      backgroundColor: context.canvasColor,
      floatingActionButton: VxBuilder(
        mutations: {AddMutation, RemoveMutation},
        builder: (context, store, status) =>
            FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, MyRoutes.cartRoute);
              },
              backgroundColor: context.theme.focusColor,
              elevation: 0.0,

              child: Icon(CupertinoIcons.cart, color: Colors.white, size: 30.0),
            ).badge(
              color: Vx.green500,
              textStyle: TextStyle(
                color: context.theme.cardColor,
                fontWeight: FontWeight.bold,
              ),
              size: 20.0,
              count: cart.items.length,
            ),
      ),
      body: SafeArea(
        child: Container(
          padding: Vx.m16,
          child: Column(
            children: [
              CatalogHeader(),
              if (CatalogModel.items != null && CatalogModel.items!.isNotEmpty)
                CatalogList().pOnly(top: 12.0, bottom: 38.0).expand()
              else
                Center(child: CircularProgressIndicator()).expand(),
            ],
          ),
        ),
      ),
    );
  }
}
