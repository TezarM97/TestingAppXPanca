import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:io/ansi.dart';
import 'package:provider/provider.dart';
import 'package:testingappxpanca/config/helper.dart';
import 'package:testingappxpanca/controller/controller.dart';
import 'package:testingappxpanca/controller/product_controller.dart';
import 'package:testingappxpanca/controller/user_controller.dart';
import 'package:testingappxpanca/model/product.dart';
import 'package:testingappxpanca/static/theme.dart';
import 'package:testingappxpanca/view/backgroundview/backgroundmodel.dart';
import 'package:testingappxpanca/view/backgroundview/backgroundmodel2.dart';
import 'package:testingappxpanca/view/detailproducts.dart';
import 'package:testingappxpanca/widget/constant.dart';
import 'package:testingappxpanca/widget/filter_product.dart';
import 'package:testingappxpanca/widget/product_card.dart';

class HalamanUtamaPage extends StatefulWidget {
  const HalamanUtamaPage({super.key});

  @override
  State<HalamanUtamaPage> createState() => _HalamanUtamaPageState();
}

class _HalamanUtamaPageState extends State<HalamanUtamaPage> {
  var scrollController = ScrollController();
  TextEditingController searchController = TextEditingController();
  TextEditingController searchControllerFilter = TextEditingController();
  List<ProductData> dataproducts = [];
  

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((_) async {
      final prods = Provider.of<ProductController>(context, listen: false);
      await prods.getProducts();
      dataproducts = prods.products!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductController>(builder: (context, prod, child){
      return Scaffold(
        body: Stack(
          children: [
            CurvedShape(),
            MotifBackground(),
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                AppBar(
                  centerTitle: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: Text('TESTING APP XPANCA'),
                ),
                Row(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width*0.7,
                      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                       
                        border: Border.all(width: 1, color: Colors.grey[400]!)
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          Icon(Icons.search, size: 18, color: greyColor,),
                          SizedBox(width: 6),
                          Expanded(
                            child: TextField(
                              textInputAction: TextInputAction.search,
                              keyboardType: TextInputType.text,
                              controller: searchController,
                              onChanged: (String value) {
                                setState(() {
                                  if (value.isEmpty) {
                                    // kalau kosong, tampilkan semua product
                                    dataproducts = prod.products;
                                  } else {
                                    Helper().loading(show: true, context: context);
                                    dataproducts = prod.products
                                        .where((element) =>
                                            element.name!.toLowerCase().contains(value.toLowerCase()))
                                        .toList();
                                    Helper().loading(show: false, context: context);

                                  }
                                });
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Cari products...",
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey,
                                ),
                              ),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(width: 4,),
                    GestureDetector(
                      onTap: (){
                        showBottomFilter(context, dataproducts);
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width*0.2,
                        alignment: Alignment.center,
                        // margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                          border: Border.all(width: 1, color: Colors.grey[400]!)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.tune, size: 25, color: blueColor,),
                            SizedBox(width: 4,),
                            Text('Filter', style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                              fontSize: 16
                            ),)
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: defaultMargin,
                      ),
                      child: Scrollbar(
                        // isAlwaysShown: true,
                        controller: scrollController,
                        radius: Radius.circular(10),
                        trackVisibility: true,
                        thickness: 5,
                        hoverThickness: 4,
                        child: SingleChildScrollView(
                          controller: scrollController,
                          child: GridView.builder(
                            // controller: scrollController,
                            shrinkWrap: true,
                            primary: false,
                            physics: BouncingScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 0,
                                    crossAxisSpacing: 0,
                                    childAspectRatio:
                                        MediaQuery.of(context).size.width /
                                            (MediaQuery.of(context)
                                                .size
                                                .height*0.65)),
                            itemBuilder: (c, i) {
                                            
                              return Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: ProductCard(
                                  onTap: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) => DetailProducts(
                                          idProducts:
                                              int.parse(dataproducts[i].productId!)),
                                    ));
                                  },
                                  productData: dataproducts[i],
                                ),
                              );
                            },
                            itemCount: dataproducts.length,
                          ),
                        ),
                      ),
                    ),
                ),
                ]),
            ),
          ],
        ),
      );
    });
  }

  void showBottomFilter(BuildContext context, List<ProductData> dataproducts) {
    String selectedSort = "asc";
    showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.grey[50],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        ),
        context: context,
        builder: (context) {
          return FractionallySizedBox(
              heightFactor: 0.35,
              child: Padding(
                 padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                    top: 12
                  ),
                child: Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.topCenter,
                                child: Text(
                                  "Filter",
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: greyColor,
                                    fontWeight: FontWeight.w500
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: (){
                                  Navigator.pop(context);
                                },
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: Icon(Icons.close, size: 25, color: greyColor,)
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width*0.2,
                                child: Text(
                                  "Urutkan dari : ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: greyColor,
                                    fontWeight: FontWeight.w500
                                  ),
                                ),
                              ),
                            Container(
                                width: MediaQuery.of(context).size.width*0.5,
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.grey.shade400),
                                ),
                                child: DropdownButton<String>(
                                  value: selectedSort, // bikin state String selectedSort = "asc";
                                  underline: SizedBox(),
                                  items: const [
                                    DropdownMenuItem(
                                      value: "asc",
                                      child: Text("Harga Terendah - Tertinggi"),
                                    ),
                                    DropdownMenuItem(
                                      value: "desc",
                                      child: Text("Harga Tertinggi - Terendah"),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    setState(() {
                                      selectedSort = value!;
                                    });
                                  },
                                ),
                              ),
                                    
                            ],
                          ),),
                          Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width * 0.2,
                                child: Text(
                                  "Kategori : ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: greyColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width * 0.5,
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.grey.shade400),
                                ),
                                child: TextField(
                                  textInputAction: TextInputAction.search,
                                  keyboardType: TextInputType.text,
                                  controller: searchControllerFilter,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Cari kategori...",
                                    hintStyle: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                              onTap: (){
                                setState(() {
                                  if (selectedSort == "asc") {
                                    dataproducts.sort((a, b) => a.harga_total!.compareTo(b.harga_total!));
                                  } else {
                                    dataproducts.sort((a, b) => b.harga_total!.compareTo(a.harga_total!));
                                  }
                                    
                                  if(searchControllerFilter.text.isNotEmpty){
                                    dataproducts.where((element) => element.cat_name!.toLowerCase().contains(searchControllerFilter.text.toLowerCase())).toList();
                                  }
                                    
                                  Navigator.pop(context);
                                });
                              },
                              child: Container(
                              width: double.infinity,
                              height: 45,
                              alignment: Alignment.center,
                              margin: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 14.0),
                              decoration: BoxDecoration(
                                color: Colors.red[300]!,
                                borderRadius: BorderRadius.all(Radius.circular(12))
                              ),
                              child: Text(
                                  "Terapkan",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                            ),
                          ),
                        )
                                    
                      ],
                    ),
                  ),
                ),
              ));
        });
  }
  
  
}