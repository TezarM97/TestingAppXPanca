import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:io/ansi.dart';
import 'package:provider/provider.dart';
import 'package:testingappxpanca/controller/product_controller.dart';
import 'package:testingappxpanca/model/product.dart';
import 'package:testingappxpanca/static/theme.dart';
import 'package:testingappxpanca/view/backgroundview/backgroundmodel.dart';
import 'package:testingappxpanca/view/backgroundview/backgroundmodel2.dart';
import 'package:testingappxpanca/widget/constant.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailProducts extends StatefulWidget {
  final int? idProducts;
  const DetailProducts({ Key? key, this.idProducts}) : super(key: key);

  @override
  State<DetailProducts> createState() => _DetailProductsState();
}

class _DetailProductsState extends State<DetailProducts> {

  ProductsData? dataproducts;
  CarouselSliderController? _carouselController;
  int _imageIndex = 0;
  String? _currentImage;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((_) async {
      final prods = Provider.of<ProductController>(context, listen: false);
      await prods.getProductsById(idProd: widget.idProducts);
      dataproducts = prods.productdatas;
    });
  }

  Future<bool> _onWillPop() {
    return Future.delayed(Duration.zero).then((_) {
      Navigator.of(context).pop();
      return true;
    });
  }


  @override
  Widget build(BuildContext context) {
   return Consumer<ProductController>(builder: (context, prod, child){
      final imagesCarousel = prod.imgDetail;
      final uImgC = imagesCarousel.toSet().toList();
      return WillPopScope(
        onWillPop: _onWillPop,
        child: Scaffold(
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
                    title: Text('Detail Layanan'),
                    leading: GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.chevron_left, size: 25, color: greyColor,)),
                  ),
                  CarouselSlider(
                  options: CarouselOptions(
                    height: 250,
                    initialPage: _imageIndex,
                    aspectRatio: 1 / 1,
                    autoPlay: true,
                    autoPlayAnimationDuration: Duration(seconds: 2),
                    autoPlayInterval: Duration(
                      seconds: 5,
                    ),
                    viewportFraction: 1,
                    onPageChanged: (index, reason) {
                      setState(() {
                        _imageIndex = index;
                        _currentImage = uImgC[index];
                      });
                    },
                  ),
                  items: uImgC
                      .map((e) {
                    log(e);
                    return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Stack(
                                children: [
                                  Container(
                                    width: MediaQuery.of(context).size.width,
                                    child: CachedNetworkImage(
                                      imageUrl: e.isNotEmpty ? "https://liracestudio.com/uploads/${e}" : "",
                                      fit: BoxFit.fill,
                                      placeholder: (context, url) => Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator()),
                                        ],
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Image.network("https://tira-sf.com/cfind/source/images/products/no-image.png"),
                                    ),
                                  ),
                                  
                                ],
                              ));
                  }).toList()),
                  SizedBox(height: 8,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Divider(
                            height: 10, thickness: 4, color: Colors.grey[200]!),
                  ),
                  Padding(
                  padding: const EdgeInsets.symmetric(horizontal: defaultMargin),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.7,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 20,
                                ),
                                Text(
                                  dataproducts?.nama ?? "",
                                  maxLines: 2,
                                  overflow: TextOverflow.clip,
                                  style: TextStyle(
                                    fontSize: 14,
                                    //fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.1,
                            child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.red[400]!,
                                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(4)),
                                ),
                                padding: EdgeInsets.all(8),
                                child: Icon(Icons.bolt, color: Colors.white, size: 24),
                              )
                          )
                        ],
                      ),
                      SelectableText(
                        'LRXP25${dataproducts!.id.toString()}' ?? "",
                        maxLines: 1,
                        style: TextStyle(fontSize: 14),
                      ),
                      SizedBox(height: 10),
                      Text(
                        dataproducts?.deskripsi ?? "",
                        maxLines: 2,
                        overflow: TextOverflow.clip,
                        style: TextStyle(
                          fontSize: 14,
                          //fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            NumberFormat.currency(decimalDigits: 0, symbol: 'Rp ')
                                .format(dataproducts?.totalHarga),
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 10),
                    ],
                  ),
                )
                ]),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: GestureDetector(
                    onTap: (){
                      setState(() {
                        String harga = NumberFormat.currency(decimalDigits: 0, symbol: 'Rp ')
                                .format(dataproducts?.totalHarga);
                        launchWhatsApp("6281338384913", "Halo, saya ingin melanjutkan pesanan dari Aplikasi Testing XPanca.\nLayanan ${dataproducts!.nama} dengan harga ${harga} dan Kode Layanan LRXP25${dataproducts!.id.toString()}");
                      });
                    },
                    child: Container(
                    margin: const EdgeInsets.all(12.0),
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.red[300]!,
                      borderRadius: BorderRadius.all(Radius.circular(12))
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      SvgPicture.asset(
                        "assets/icons/wa-white.svg",
                        color: Colors.white,
                        width: 30,
                        height: 30,

                      ),
                      SizedBox(width: 8,),
                                  
                      Text(
                          "Lanjutkan Pesanan",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
         
        ),
      );
    });
  }

  Future<void> launchWhatsApp(String phone, String message) async {
  final Uri url = Uri.parse("https://wa.me/$phone?text=${Uri.encodeComponent(message)}");
  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
    throw Exception("Tidak bisa membuka WhatsApp");
  }
}
}