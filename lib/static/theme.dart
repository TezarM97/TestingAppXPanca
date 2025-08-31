import 'dart:io';

import 'package:flutter/material.dart';
import 'package:testingappxpanca/widget/constant.dart';

// Color blackColor = Color(0xff)
const Color greenColor = Color(0xff11A74D);
const Color blueColor = Color(0xff3d9dfa);
const Color blueTiraColor = Color(0xff6BD0D5);
const Color lightGreenColor = Color(0xffe9f7ef);
const Color thinGreenColor = Color(0xffDAF0E3);
const Color orangeColor = Color(0xffD17017);
const Color lightOrangeColor = Color(0x1aD17017);
const Color mainBrown = Color(0xFFD17017);
const Color redColor = Colors.red;
Color greyColor = Colors.grey[500]!;
Color lightGreyColor = Colors.grey[400]!;
Color darkGreyColor = Colors.grey[800]!;
Color greyBackground = Colors.grey[200]!;

Widget buildDotedDivider(double? width) {
  int? n = width! ~/ 5;
  return Row(
    children: List.generate(
        n,
        (index) => (index % 2 == 0)
            ? Container(
                height: 2,
                width: width / n,
                color: Color(0xFFE4E4E4),
              )
            : SizedBox(
                width: width / n,
              )),
  );
}

TextStyle getTextStyle(
    {double? fontSize = 14,
    FontWeight fontWeight = FontWeight.bold,
    String? fontFamily = "sans"}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    fontFamily: fontFamily,
  );
}

TextStyle headerStyle = TextStyle(
  color: darkGreyColor,
  fontSize: 16,
  fontWeight: FontWeight.bold,
);

BorderRadius borderBadgeLive = BorderRadius.only(
    bottomLeft: Radius.circular(8),
    topLeft: Radius.circular(8),
    topRight: Radius.circular(8));

BorderRadius borderPinProduct = BorderRadius.only(
  topLeft: Radius.circular(20),
  topRight: Radius.circular(20),
  bottomLeft: Radius.zero,
  bottomRight: Radius.circular(25),
);

Text badgePromoLive() {
  return Text.rich(
    TextSpan(
      text: '', // Tanda eksklusif
      style: TextStyle(
        fontSize: 10,
      ),
      children: [
        WidgetSpan(
          child: Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: lightGreenColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '🔥 Eksklusif Di LIVE',
              style: TextStyle(
                color: greenColor,
                fontSize: 8,
              ),
            ),
          ),
        ),
        TextSpan(text: '   '),
        WidgetSpan(
          child: Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Color(0xFFfffec8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '⚡️ Flash Sale ',
              style: TextStyle(
                color: Color(0xFFFFBF00),
                fontSize: 8,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Text badgeBrand({String title = ""}) {
  return Text.rich(
    WidgetSpan(
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: lightGreenColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: greenColor,
            fontSize: 10,
          ),
        ),
      ),
    ),
  );
}

Widget badgeSectionLive(
    {double? fontSize = 12, Color fontColor = Colors.white}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: redColor, // Warna latar belakang teks "Live"
      borderRadius: borderBadgeLive,
    ),
    child: Text(
      'Live',
      style: TextStyle(
        fontSize: fontSize,
        color: fontColor,
      ),
    ),
  );
}

Widget imageSectionLive(BuildContext context,
    {String image = imgDefaultLive,
    String? imagePrep = '',
    double widthPict = 60}) {
  return Container(
      width: widthPict,
      height: widthPict,
      decoration: BoxDecoration(
          color: Colors.grey[700],
          borderRadius: BorderRadius.circular(50),
          image: DecorationImage(
            image: NetworkImage(
              image,
            ),
          ),
          border: Border.all(
            color: Colors.white,
            width: 2,
          )),
      child: (imagePrep != null && imagePrep != '')
          ? ClipOval(
              child: Image.file(
                File(imagePrep),
                height: 60,
                width: 60,
                fit: BoxFit.cover,
              ),
            )
          : ClipOval(
              child: Image.network(
                image,
                height: 60,
                width: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, url, error) => Image.network(
                  linkImgDefault,
                ),
              ),
            ));
}

Widget AnimationWidget(
    {Widget? child, Color? color, EdgeInsetsGeometry? padding}) {
  return AnimatedContainer(
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
    child: child,
    color: color,
    padding: padding,
  );
}

abstract class BtnStyle {
  static var border15 = ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  );
}

abstract class TxtStyle {
  static TextStyle label = TextStyle(
    color: darkGreyColor,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static TextStyle hintGrey = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Colors.grey,
  );

  static TextStyle textInputLabel = TextStyle(
    color: Colors.black,
    fontSize: 14,
    fontWeight: FontWeight.w300,
  );
}

InputDecoration textInputDecoration(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: TxtStyle.hintGrey,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
    ),
    fillColor: Colors.white,
    filled: true);

Color setButtonColor(int cartQty, bool btnStatus, bool isBtnAdd) {
  if (btnStatus == false) {
    return Colors.grey[400]!;
  }

  if (isBtnAdd) {
    return greenColor;
  }

  if (cartQty > 0 && !isBtnAdd) {
    return greenColor;
  }

  return Colors.grey;
}
