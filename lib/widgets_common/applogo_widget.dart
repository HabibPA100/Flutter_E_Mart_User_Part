import 'package:my_e_mart_user_part/consts/consts.dart';

Widget applogoWidget() {
  //using velocity X
  return Image.asset(icAppLogo)
      .box
      .white
      .size(87, 87)
      .padding(EdgeInsets.all(8))
      .rounded
      .make();
}
