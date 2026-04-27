import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ouron/Components/CardForFavorite.dart';
import 'package:ouron/Components/MyColor.dart';
import 'package:ouron/Components/MyText.dart';

class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoriteState();
}

List MyListForInstrouments = [
  {
    "image": "images/images (1).jpg",
    "name": "Gibson Les Paul Standard",
    "price": "320",
  },
  {
    "image": "images/images (1).jpg",
    "name": "Gibson Les Paul Standard",
    "price": "320",
  },
  {
    "image": "images/images (1).jpg",
    "name": "Gibson Les Paul Standard",
    "price": "320",
  },
  {
    "image": "images/images (1).jpg",
    "name": "Gibson Les Paul Standard",
    "price": "320",
  },
];

class _FavoriteState extends State<Favorite> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 24.w, top: 20.h, right: 25.w, bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            yourtext: "Your Favorites",
            fontFamily: "EB Garamond",
            fontStyle: FontStyle.normal,
            textColor: MyColor.colorForTitleInFavoriteInDark,
            fontSize: 32.sp,
            fontWeight: FontWeight.w400,
          ),

          SizedBox(
            height: 72.h,
            width: 342.w,
            child: MyText(
              yourtext:
                  "A curated collection of your most covetedinstruments, awaiting their moment in yourmasterpiece.",
              fontFamily: "Manrope",
              fontStyle: FontStyle.normal,
              textColor: MyColor.colorForSubTitleInFavoriteInDark,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 24),
          Expanded(
            child: (MyListForInstrouments.isEmpty)
                ? Container(
                    height: 200.h,
                    width: 342.w,
                    alignment: Alignment.center,
                    child: MyText(
                      yourtext: "Your favorites list is empty.",
                      fontFamily: "Manrope",
                      fontStyle: FontStyle.normal,
                      textColor: MyColor.colorForSubTitleInFavoriteInDark,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) {
                      return Cardforfavorite(
                        imagepath: MyListForInstrouments[index]['image'],
                        nameINstrument: MyListForInstrouments[index]['name'],
                        price: double.parse(
                          MyListForInstrouments[index]['price'],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 24.h),
                    itemCount: MyListForInstrouments.length,
                  ),
          ),
        ],
      ),
    );
  }
}
