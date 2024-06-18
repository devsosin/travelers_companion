import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:travelers_companion/features/gallery/screens/gallery_form.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';

import '../model/location.dart';

class InfoWindowComp extends StatelessWidget {
  final CustomInfoWindowController controller;
  final Location location;
  Function? removePin;
  Function? createPin;

  InfoWindowComp(
      {super.key,
      required this.controller,
      required this.location,
      this.removePin,
      this.createPin});

  // 갤러리 생성 화면으로 이동하는 함수
  void _openGalleryFormScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (context) => GalleryFormScreen(location: location)),
    );
  }

  Map<String, String> countryIcons = {
    "Japan":
        "https://aloy.oss-cn-hangzhou.aliyuncs.com/h5store/395ce69f59dbfbc92399de7fe6867a36.png",
    "Thailand":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/taiguo.png",
    "Macao":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/aomen.png",
    "Hong Kong":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/xianggang.png",
    "China":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/cn.png",
    "Singapore":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/xinjiapo.png",
    "Canada":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/jianada.png",
    "United States":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/meiguo.png",
    "Germany":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/deguo.png",
    "France":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/faguo.png",
    "Britain":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/yingguo.png",
    "United Kingdom":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/yingguo.png",
    "Italy":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/yidali.png",
    "Spain":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/xibanya.png",
    "Indonesia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/yindunixiya3G.png",
    "Malaysia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/malaixiya.png",
    "South Korea":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/hanguo.png",
    "Taiwan":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/taiwan.png",
    "UAE":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/alianqiu.png",
    "Vietnam":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/vn.png",
    "Philippines":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/feilvbin.png",
    "Yemen":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/ye.png",
    "Iran":
        "https://aloy.oss-cn-hangzhou.aliyuncs.com/h5store/ae0bd8a87fe31e6297d9b61ae5b6dd98.png",
    "Ecuador":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/eguaduoer3G.png",
    "Turkey":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/tuerqi.png",
    "Norway":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/nuowei.png",
    "Laos":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/laowo3G.png",
    "Romania":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/luomaniya3G.png",
    "Switzerland":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/ruishi.png",
    "French Guiana":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/gf.png",
    "Bulgaria":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/baojialiya.png",
    "India":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/in.png",
    "Morocco":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/ma.png",
    "Argentina":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/agenting3G.png",
    "Denmark":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/danmai.png",
    "Nepal":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/np.png",
    "Slovenia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/siluowenniya.png",
    "Croatia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/keluodiya.png",
    "Liechtenstein":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/liezhidunshideng3G.png",
    "Russia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/eluosi.png",
    "Cambodia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/jianpuzhai.png",
    "Mozambique":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/mz.png",
    "Chile":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/zhili3G.png",
    "Ghana":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/gh.png",
    "Brunei Darussalam":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/bn.png",
    "Finland":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/fenlan.png",
    "Pakistan":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/pk.png",
    "Tanzania":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/tz.png",
    "Mongolia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/mn.png",
    "Austria":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/aodili.png",
    "Algeria":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/dz.png",
    "New Zealand":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/xinxilan3G.png",
    "Slovakia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/siluofake.png",
    "Hungary":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/xiongyali.png",
    "Sri Lanka":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/lk.png",
    "Saudi Arabia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/sa.png",
    "Nicaragua":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/nijialagua3G.png",
    "Greece":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/xila.png",
    "Brazil":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/baxi.png",
    "Fiji":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/fj.png",
    "Poland":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/bolan.png",
    "Iceland":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/bingdao.png",
    "Australia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/au.png",
    "Oman":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/om.png",
    "EI Salvador":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/saerwaduo3G.png",
    "Lithuania":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/litaowan.png",
    "Cyprus":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/saipulusi.png",
    "Guam":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/gu.png",
    "Sultan":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/sd.png",
    "Kuwait":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/kw.png",
    "Netherlands":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/helan.png",
    "Portugal":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/putaoya.png",
    "Uruguay":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/wulagui3G.png",
    "Malta":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/maerta3G.png",
    "Bangladesh":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/bd.png",
    "Estonia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/aishaniya.png",
    "Panama":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/banama3G.png",
    "Republic of Ireland":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/aierlan3G.png",
    "Luxembourg":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/lusenbao.png",
    "Czech Republic":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/jieke.png",
    "Sweden":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/ruidian.png",
    "Kazakhstan":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/kz.png",
    "Qatar":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/qa.png",
    "Uzbekistan":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/uz.png",
    "Jordan":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/jo.png",
    "Mexico":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/moxige3G.png",
    "Congo":
        "https://aloy.oss-cn-hangzhou.aliyuncs.com/h5store/cf3997dca4fab642822f898acf8c2866.png",
    "Belgium":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/bilishi.png",
    "Egypt":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/eg.png",
    "Peru":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/bilu3G.png",
    "Israel":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/il.png",
    "Latvia":
        "https://op-flow-public.oss-cn-hangzhou.aliyuncs.com/module/country/latuoweiya.png"
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: gray3Color,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: gray2Color),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(5),
          ),
        ),
        shadows: const [
          BoxShadow(
            color: Colors.black,
            blurRadius: 4,
            offset: Offset(0, 4),
            spreadRadius: 0,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // header
          Container(
            decoration: ShapeDecoration(
              color: mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Row(children: [
                      // 국가별 이미지 가져오기
                      Image.network(
                        countryIcons[location.country] != null
                            ? countryIcons[location.country]!
                            : 'https://cdn-icons-png.flaticon.com/32/39/39897.png',
                        width: 14.0,
                      ),
                      SizedBox(width: 12.0),
                      Text(
                        location.country, // 한글로 변환
                        style: TextStyle(color: gray3Color),
                      ),
                    ]),
                  ),
                  Flexible(
                      child: GestureDetector(
                          onTap: () => controller.hideInfoWindow!(),
                          child: Icon(Icons.close, color: gray3Color))),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.0),
          // body
          Center(
              child: Text(
            location.village != ''
                ? location.village
                : location.state, // 줌 상태 체크
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
          )),
          SizedBox(height: 12.0),
          // 버튼
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Flexible(
                    child: BaseButtonComp(
                        onClicked: () {
                          _openGalleryFormScreen(context);
                        },
                        label: '사진첩 추가',
                        iconColor: mainColor,
                        bgColor: subColor)),
                SizedBox(width: 8.0),
                Flexible(
                    child: BaseButtonComp(
                        onClicked: () {
                          if (removePin != null) {
                            removePin!();
                          }
                          if (createPin != null) {
                            createPin!();
                          }
                        },
                        label: removePin != null ? '핀 제거' : '핀 등록',
                        iconColor: mainColor,
                        bgColor: subColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
