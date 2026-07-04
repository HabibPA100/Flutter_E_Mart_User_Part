import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_e_mart_user_part/consts/consts.dart';
import 'package:my_e_mart_user_part/services/firestore_services.dart';
import 'package:my_e_mart_user_part/views/chat_screen/chat_screen.dart';
import 'package:my_e_mart_user_part/widgets_common/loading_indication.dart';
import 'package:get/get.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
          title:
              'Messages'.text.color(darkFontGrey).fontFamily(semibold).make()),
      body: StreamBuilder(
        stream: FirestoreServices.getAllMessages(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(child: loadingIndicator());
          } else if (snapshot.data!.docs.isEmpty) {
            return Center(
                child:
                    'No messages yet'.text.color(darkFontGrey).makeCentered());
          } else {
            var data = snapshot.data!.docs;
            return Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (BuildContext context, index) {
                          return Card(
                            child: ListTile(
                              onTap: () {
                                Get.to(() => ChatScreen(), arguments: [
                                  data[index]['friend_name'],
                                  data[index]['toId']
                                ]);
                              },
                              leading: CircleAvatar(
                                backgroundColor: redColor,
                                child: Icon(
                                  Icons.person,
                                  color: whiteColor,
                                ),
                              ),
                              title: '${data[index]['friend_name']}'
                                  .text
                                  .fontFamily(semibold)
                                  .size(25)
                                  .color(darkFontGrey)
                                  .make(),
                              subtitle: '${data[index]['last_msg']}'
                                  .text
                                  .size(17)
                                  .make(),
                            ),
                          );
                        }),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
