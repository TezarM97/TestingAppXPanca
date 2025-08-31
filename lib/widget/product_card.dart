import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:testingappxpanca/controller/controller.dart';
import 'package:testingappxpanca/model/product.dart';

class ProductCard extends StatelessWidget {
  final ProductData productData;
  final Function() onTap;
  final bool? shouldShowRateFave;

  const ProductCard({Key? key,
    required this.productData,
    required this.onTap,
    this.shouldShowRateFave}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    DateTime? now = DateTime.now();
    String? formattedDate = DateFormat('yyyy-MM-dd – kk:mm').format(now);
    // final custId = USER_CONTROLLER(context).userModel?.data?.customerId;
    return GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(),
          child: Card(
            elevation: 2,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                        // height: 60,
                        // width: 150,
                        child: 
                        // productData.thumbnail != null &&
                        //         productData.is_flash_sale == 1 &&
                        //         formattedDate.compareTo(
                        //                 productData.flash_sale_date!) <
                        //             1
                        //     ? Stack(
                        //         children: [
                        //           Container(
                        //             child: CachedNetworkImage(
                        //               imageUrl: productData.thumbnail ?? "",
                        //               placeholder: (context, url) => Center(
                        //                 child: SizedBox(
                        //                     height: 20,
                        //                     width: 20,
                        //                     child:
                        //                         CircularProgressIndicator()),
                        //               ),
                        //               errorWidget: (context, url, error) =>
                        //                   Consumer<ControllerDashboard>(
                        //                       builder: (context, p, ch) {
                        //                 return Image.network(
                        //                     'https://tira-sf.com/cfind/source/images/products/no-image.png');
                        //               }),
                        //             ),
                        //           ),
                        //           Positioned(
                        //               top:
                        //                   -18, //change  according to your use case position
                        //               right:
                        //                   0, // change  according to your use case position
                        //               child: Container(
                        //                 child: CachedNetworkImage(
                        //                   //imageUrl: "https://tira-sf.id/cfind/source/images/products/flash-icon.png",
                        //                   imageUrl:
                        //                       productData.flash_sale_image!,
                        //                   width: 50,
                        //                   height: 60,
                        //                   errorWidget:
                        //                       (context, url, error) =>
                        //                           Icon(Icons.error),
                        //                 ),
                        //                 /*child: Row(
                        //                         children: [Text('FLASH')],
                        //                       ),*/
                        //               ))
                        //         ],
                        //       )
                        //     : 
                            ClipRRect(
                              borderRadius: BorderRadius.only(topRight: Radius.circular(12), topLeft: Radius.circular(12)),
                              child: CachedNetworkImage(
                                width: double.infinity,
                                height: double.infinity,
                                  imageUrl: productData.thumbnail != null ? "https://liracestudio.com/uploads/${productData.thumbnail}" : "",
                                  // imageBuilder: (context, linkImgDefault) => Container(
                                  //   decoration: BoxDecoration(
                                  //     image: DecorationImage(
                                  //       image: linkImgDefault,
                                  //       fit: BoxFit.cover,
                                  //       // colorFilter: ColorFilter.mode(
                                  //       //     Colors.red, BlendMode.colorBurn),
                                  //     ),
                                  //   ),
                                  // ),
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator()),
                                    ],
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Consumer<ControllerDashboard>(
                                          builder: (context, p, ch) {
                                    return Image.network("https://tira-sf.com/cfind/source/images/products/no-image.png");
                                  }),
                                          
                                  // Image.network('$linkImgDefault'),
                                ),
                            )),
                  ),
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          // "Yupi Gummy Bear",
                          productData.name!,
                          maxLines: 2,
                          overflow: TextOverflow.clip,
                          style: TextStyle(fontSize: 12),
                          //fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          // 'YP123456',
                          productData.cat_name!,
                          style:
                              TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                        ),
                        Text(
                          NumberFormat.currency(decimalDigits: 0, symbol: 'Rp ')
                              .format(productData.harga!),
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            decorationThickness: 1.0,
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Text(
                          NumberFormat.currency(decimalDigits: 0, symbol: 'Rp ')
                              // .format(10000),
                              .format(productData.harga_total!),
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                  
                        if (shouldShowRateFave == null) ...[
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              // productData.rate == null
                                  // ? 
                                  Text('⭐ 0.0 (0)'),
                                  // : Text('⭐ ' +
                                  //         '${productData.rate}' +
                                  //         ' (${productData.review})'
                  
                                  //     // '${productData.rate}' ??
                                  //     //     '0.0' + '(${productData.review})' ??
                                  //     //     '(0)',
                                  //     // + '${productData.rating}' + ' (286)',
                                  //     ),
                              SizedBox(
                                width: 3,
                              ),
                              
                            ],
                          )
                        ]
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ));
  }
}
