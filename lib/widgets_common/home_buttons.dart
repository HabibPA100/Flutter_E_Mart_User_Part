import 'package:my_e_mart_user_part/consts/consts.dart';

Widget homeButtons({String? title, height, width, icon, onPress}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset(icon, width: 26),
      10.heightBox,
      title!.text.fontFamily(semibold).color(darkFontGrey).make()
    ],
  ).box.rounded.white.size(height, width).make();
}
