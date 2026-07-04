// ignore_for_file: unused_import

import 'package:my_e_mart_user_part/consts/consts.dart';
import 'package:bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:my_e_mart_user_part/controllers/home_controller.dart';
import 'package:my_e_mart_user_part/views/cart_screen/cart_screen.dart';
import 'package:my_e_mart_user_part/views/category_screen/category_screen.dart';
import 'package:my_e_mart_user_part/views/home_screen/home_screen.dart';
import 'package:my_e_mart_user_part/views/profile_screen/profile_screen.dart';
import 'package:my_e_mart_user_part/widgets_common/exitDialog.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    //init home controller
    var controller = Get.put(HomeController());

    var navbarItem = [
      BottomNavigationBarItem(
          icon: Image.asset(
            icHome,
            width: 26,
          ),
          label: home),
      BottomNavigationBarItem(
          icon: Image.asset(
            icCategories,
            width: 26,
          ),
          label: categories),
      BottomNavigationBarItem(
          icon: Image.asset(
            icCart,
            width: 26,
          ),
          label: cart),
      BottomNavigationBarItem(
          icon: Image.asset(
            icProfile,
            width: 26,
          ),
          label: account),
    ];

    var navbody = [
      const HomeScreen(),
      const CategoryScreen(),
      const CartScreen(),
      const ProfileScreen()
    ];

    return WillPopScope(
      onWillPop: () async {
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => exitDialog(context));
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.amber[300],
        body: Column(
          children: [
            Obx(() => Expanded(
                child: navbody.elementAt(controller.CurentNavIndex.value)))
          ],
        ),
        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            currentIndex: controller.CurentNavIndex.value,
            items: navbarItem,
            selectedItemColor: redColor,
            selectedLabelStyle: TextStyle(fontFamily: semibold),
            backgroundColor: whiteColor,
            type: BottomNavigationBarType.fixed,
            onTap: (value) => controller.CurentNavIndex.value = value,
          ),
        ),
      ),
    );
  }
}
