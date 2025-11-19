import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../core/extensions.dart';

class AdminListScreen extends StatelessWidget {
  const AdminListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context); // ✅ initialize scaling

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Admin List",
          style: TextStyle(fontSize: ScreenUtilHelper.fontSize(18)),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('admins').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final admins = snapshot.data!.docs;

          return ListView.separated(
            padding: EdgeInsets.all(ScreenUtilHelper.width(12)),
            separatorBuilder: (_, __) => Divider(thickness: ScreenUtilHelper.height(1)),
            itemCount: admins.length,
            itemBuilder: (context, index) {
              final admin = admins[index].data() as Map<String, dynamic>;

              return Card(
                elevation: 2,
                margin: EdgeInsets.symmetric(vertical: ScreenUtilHelper.height(6)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ScreenUtilHelper.radius(12)),
                ),
                child: ListTile(
                  leading: Text(
                    "${index + 1}",
                    style: TextStyle(fontSize: ScreenUtilHelper.fontSize(16)),
                  ),
                  title: Text(
                    admin['staffName'] ?? 'N/A',
                    style: TextStyle(
                      fontSize: ScreenUtilHelper.fontSize(18),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("DOJ: ${admin['doj'] ?? ''}", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                      Text("Username: ${admin['username'] ?? ''}", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                      Text("Password: ${admin['password'] ?? ''}", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                      if (admin['comments'] != null)
                        Text("Comments: ${admin['comments']}", style: TextStyle(fontSize: ScreenUtilHelper.fontSize(14))),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      Icons.delete,
                      color: Colors.red,
                      size: ScreenUtilHelper.fontSize(22),
                    ),
                    onPressed: () {
                      FirebaseFirestore.instance
                          .collection('admins')
                          .doc(admins[index].id)
                          .delete();
                      Get.snackbar("Deleted", "Admin removed");
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
