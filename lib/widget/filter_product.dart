import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:provider/provider.dart';
import 'package:testingappxpanca/config/helper.dart';
import 'package:testingappxpanca/controller/product_controller.dart';
import 'package:testingappxpanca/model/category.dart';
import 'package:testingappxpanca/static/theme.dart';
import 'package:testingappxpanca/widget/constant.dart';
import 'package:testingappxpanca/widget/custom_radio.dart';

class FilterProductPage extends StatefulWidget {
  final List<CategoryData> categories;
  const FilterProductPage({Key? key, required this.categories}) : super(key: key);

  @override
  _FilterProductPageState createState() => _FilterProductPageState();
}

class _FilterProductPageState extends State<FilterProductPage> {
  String? _selectedSortName;
  int? _selectedSortIndex;
  int? _selectedCategoryIndex;
  String? _selectedCategoryName;
  int? _selectedPrincipalId;
  String? _selectedPrincipalName;
  // int? _limit;
  // String? _order = "";
  // int? _priceMin = 0;
  // int? _priceMax = 9999999;
  // String? _p = "";
  // String? _principalId = "";
  // String? _categoryId = "";
  // bool? _categorySelected = false;
  // int? _categoryIndex;
  var _isLoading = false;
  TextEditingController minPriceController = TextEditingController();
  TextEditingController maxPriceController = TextEditingController();

  List<FocusNode> focusNode = List.generate(2, (index) => FocusNode());

  // FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    minPriceController.dispose();
    maxPriceController.dispose();
    // _focusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: KeyboardActions(
        config: KeyboardActionsConfig(
            keyboardActionsPlatform: KeyboardActionsPlatform.IOS,
            keyboardBarColor: Colors.grey[200],
            nextFocus: true,
            actions: [
              KeyboardActionsItem(focusNode: focusNode[0], toolbarButtons: [
                (node) {
                  return GestureDetector(
                    onTap: () {
                      Helper().dissmissKeyboardEdit(context: context);
                    },
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(8, 8, 8, 15),
                      child: Text('Done'),
                    ),
                  );
                }
              ]),
              KeyboardActionsItem(focusNode: focusNode[1], toolbarButtons: [
                (node) {
                  return GestureDetector(
                    onTap: () {
                      Helper().dissmissKeyboardEdit(context: context);
                    },
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(8, 8, 8, 15),
                      child: Text('Done'),
                    ),
                  );
                }
              ]),
            ]),
        child: Container(
          color: Color(0xff757575),
          height: MediaQuery.of(context).size.height * 0.9,
          child: Container(
            height: MediaQuery.of(context).size.height * 0.9,
            padding:
                EdgeInsets.symmetric(horizontal: defaultMargin, vertical: 20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30))),
            child: Stack(children: [
              ListView(children: [
                SizedBox(
                  height: 80,
                ),
                Padding(
                  padding:
                      EdgeInsets.only(left: defaultMargin, top: 10, bottom: 4),
                  child: Text(
                    'URUT BERDASARKAN',
                    style: TextStyle(
                        color: Color(0xff696969),
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                ),
                Consumer<ProductController>(
                  builder: (context, prod, ch) => Column(
                      children: sortList
                          .map((e) => CustomRadio<int>(
                                label: e.label!,
                                style: TextStyle(fontWeight: FontWeight.w700),
                                padding: EdgeInsets.all(0),
                                groupValue: _selectedSortIndex,
                                value: e.index,
                                onChanged: (int? newIndex) {
                                  setState(() {
                                    _selectedSortIndex = newIndex;
                                    _selectedSortName = e.label;

                                    // if (newIndex == 0) {
                                    //   prod.products.sort((a, b) {
                                    //     return a.amount.compareTo(b.amount);
                                    //   });
                                    // }
                                  });
                                },
                              ))
                          .toList()),
                ),
                Padding(
                  padding:
                      EdgeInsets.only(left: defaultMargin, top: 10, bottom: 4),
                  child: Text(
                    'KATEGORI PRODUK',
                    style: TextStyle(
                        color: Color(0xff696969),
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                ),
                Column(
                    children: widget.categories
                        .map((e) => CustomRadio<int>(
                              label: e.title!,
                              style: TextStyle(fontWeight: FontWeight.w700),
                              padding: EdgeInsets.all(0),
                              groupValue: _selectedCategoryIndex,
                              value: e.categoryId,
                              onChanged: (int? newIndex) {
                                setState(() {
                                  _selectedCategoryIndex = newIndex;
                                  _selectedCategoryName = e.title;
                                });

                                log(e.title!);
                                log("$_selectedCategoryIndex");
                              },
                            ))
                        .toList()),
                Padding(
                  padding:
                      EdgeInsets.only(left: defaultMargin, top: 10, bottom: 4),
                  child: Text(
                    'BRANDS',
                    style: TextStyle(
                        color: Color(0xff696969),
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                ),
                Consumer<ProductController>(
                  builder: (ctx, prod, ch) => Column(
                      children: prod.principals
                          .map((e) => CustomRadio<int>(
                                label: e.title!,
                                style: TextStyle(fontWeight: FontWeight.w700),
                                padding: EdgeInsets.all(0),
                                groupValue: _selectedPrincipalId,
                                value: e.principalId,
                                onChanged: (int? newIndex) {
                                  setState(() {
                                    _selectedPrincipalId = newIndex;
                                    _selectedPrincipalName = e.title;
                                  });

                                  log(e.title!);
                                  log("$_selectedPrincipalId");
                                },
                              ))
                          .toList()),
                ),
                Padding(
                  padding:
                      EdgeInsets.only(left: defaultMargin, top: 10, bottom: 4),
                  child: Text(
                    'HARGA',
                    style: TextStyle(
                        color: Color(0xff696969),
                        fontWeight: FontWeight.w600,
                        fontSize: 12),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  height: 50,
                  padding: EdgeInsets.symmetric(horizontal: defaultMargin),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          // autofocus: true,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(10),
                            hintText: "Terendah",
                            fillColor: Colors.grey[200],
                            filled: true,
                            // border: InputBorder.none,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(
                                width: 0,
                                style: BorderStyle.none,
                              ),
                            ),
                          ),
                          controller: minPriceController,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.number,
                          focusNode: focusNode[0],
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: TextField(
                          // autofocus: true,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(10),
                            hintText: "Tertinggi",
                            fillColor: Colors.grey[200],
                            filled: true,
                            // border: InputBorder.none,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(
                                width: 0,
                                style: BorderStyle.none,
                              ),
                            ),
                          ),
                          controller: maxPriceController,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.number,
                          focusNode: focusNode[1],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 150,
                ),
                SizedBox(
                  height: MediaQuery.of(context).viewInsets.bottom,
                ),
              ]),
              Container(
                color: Colors.white,
                height: 80,
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 50),
                        Spacer(),
                        Container(
                          height: 8,
                          width: 100,
                          decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(50)),
                        ),
                        Spacer(),
                        SizedBox(width: 50)
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // SizedBox(width: 30),
                          GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedSortIndex = null;
                                  _selectedCategoryIndex = null;
                                  _selectedPrincipalId = null;
                                  minPriceController.text = "".trim();
                                  maxPriceController.text = "".trim();
                                  // categoryList.forEach((e) {
                                  //   e.isSelected = false;
                                  // });
                                });
                                print(_selectedSortIndex);
                              },
                              child: Text('Reset',
                                  style: TextStyle(
                                    color: Color(0xff11A74D),
                                  ))),
                          Spacer(),
                          Text('Filter Produk',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w700)),
                          Spacer(),
                          IconButton(
                              icon: Icon(
                                Icons.close_rounded,
                                size: 20,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                Navigator.of(context).pop();
                              })
                        ],
                      ),
                    ),
                    SizedBox(height: 5),
                    Divider(),
                  ],
                ),
              ),
              buildBottomButton()
            ]),
          ),
        ),
      ),
    );
  }

  Widget buildBottomButton() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
          height: 70,
          width: double.infinity,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: defaultMargin, vertical: 10),
            child: _isLoading
                ? CircularProgressIndicator()
                : Consumer<ProductController>(builder: (context, product, c) {
                    return ElevatedButton(
                      onPressed: () async {
                        // sorting by harga tertinggi

                        // setState(() {
                        //   product.products.sort((a, b) {
                        //     return b.amount.compareTo(a.amount);
                        //   });
                        // });

                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //       builder: (context) => ProductListPage2(
                        //             productSorting: _selectedSortIndex,
                        //             productSortingName: _selectedSortName,
                        //             categoryId: _selectedCategoryIndex,
                        //             categoryName: _selectedCategoryName,
                        //             principalId: _selectedPrincipalId,
                        //             principalName: _selectedPrincipalName,
                        //             priceMin:
                        //                 int.tryParse(minPriceController.text),
                        //             priceMax:
                        //                 int.tryParse(maxPriceController.text),
                        //           )),
                        // );
                      },
                      child: Center(
                        child: Text('Terapkan',
                            style: TextStyle(color: Colors.white)),
                      ),
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(blueColor),
                          shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5)))),
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(5),
                      // ),
                      // color: Color(0xff11A74D),
                    );
                  }),
          )),
    );
  }
}

class SortByFilter {
  final String? label;
  final int? index;

  SortByFilter({this.label, this.index});
}

List<SortByFilter> sortList = [
  SortByFilter(label: "Harga (Rendah - Tinggi)", index: 0),
  SortByFilter(label: "Harga (Tinggi - Rendah)", index: 1),
  // SortByFilter(label: "Ulasan", index: 3),
  // SortByFilter(label: "Penjualan", index: 4),
  SortByFilter(label: "Terbaru", index: 2),
];

class CategoryFilter {
  final String? label;
  final int? index;
  bool? isSelected;

  CategoryFilter({this.label, this.index, this.isSelected = false});
}

